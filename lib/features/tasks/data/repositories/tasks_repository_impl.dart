import 'package:azodha/core/error/failures.dart';
import 'package:azodha/core/services/connectivity_service.dart';
import 'package:azodha/features/tasks/data/datasources/tasks_local_data_source.dart';
import 'package:azodha/features/tasks/data/datasources/tasks_remote_data_source.dart';
import 'package:azodha/features/tasks/data/models/task_model.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TasksRepository)
class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource _remoteDataSource;
  final TasksLocalDataSource _localDataSource;
  final ConnectivityService _connectivityService;

  TasksRepositoryImpl({
    required TasksRemoteDataSource remoteDataSource,
    required TasksLocalDataSource localDataSource,
    required ConnectivityService connectivityService,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource,
       _connectivityService = connectivityService;

  /// Get tasks
  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks() async {
    final localTaskList = await _localDataSource.getTasks();

    try {
      final remoteTaskList = await _remoteDataSource.getTodos();

      /// We need to keep track of locally modified tasks because backend does not maintain status for deleted, completed and added tasks.
      final mergedTaskList = _mergeTasksBetweenLocalAndRemote(remoteTaskList, localTaskList);

      /// Refresh data in local storage
      await _localDataSource.clearCache();
      await _localDataSource.cacheTasks(mergedTaskList);

      return Right(_mapToEntities(mergedTaskList));
    } catch (e) {
      // If remote fetch fails, return local data correctly ordered.
      if (localTaskList.isNotEmpty) return Right(_mapToEntities(localTaskList));
      return Left(ErrorHandler.handleException(e));
    }
  }

  /// Add task
  ///
  @override
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task) async {
    final localId = DateTime.now().millisecondsSinceEpoch;
    final taskToSave = task.toModel().copyWith(id: localId);

    /// Cache task
    await _localDataSource.cacheTasks([taskToSave]);

    try {
      await _remoteDataSource.createTodo(task.fromEntity());
      final syncedModel = taskToSave.copyWith(isSynced: true);
      await _localDataSource.cacheTasks([syncedModel]);
      return Right(syncedModel.toEntity());
    } catch (e) {
      return Right(taskToSave.toEntity());
    }
  }

  /// Update task completed/not-completed
  ///
  @override
  Future<Either<Failure, TaskEntity>> updateTaskCompleted(int id, bool completed) async {
    final tasks = await _localDataSource.getTasks();
    final taskToUpdate = tasks.firstWhere((t) => t.id == id);

    final updatedLocally = taskToUpdate.copyWith(completed: completed, isSynced: false);
    await _localDataSource.cacheTasks([updatedLocally]);

    try {
      await _remoteDataSource.updateTodo(id, {'completed': completed});
      final updatedSynced = updatedLocally.copyWith(isSynced: true);
      await _localDataSource.cacheTasks([updatedSynced]);
      return Right(updatedSynced.toEntity());
    } catch (e) {
      return Right(updatedLocally.toEntity());
    }
  }

  /// Delete task
  ///
  @override
  Future<Either<Failure, void>> deleteTask(int id) async {
    final tasks = await _localDataSource.getTasks();
    final taskToDelete = tasks.firstWhere((t) => t.id == id);

    /// Mark as deleted for local sync purposes
    final markedDeleted = taskToDelete.copyWith(isDeleted: true, isSynced: false);
    await _localDataSource.cacheTasks([markedDeleted]);

    try {
      await _remoteDataSource.deleteTodo(id);
      await _localDataSource.deleteTask(id);
    } catch (e) {}
    return const Right(null);
  }

  /// Sync task when connection is restored
  ///
  @override
  Future<Either<Failure, void>> syncTasks() async {
    if (!(await _connectivityService.isConnected)) {
      return const Left(Failure("No internet connection. Will attempt to sync later when connection is restored"));
    }

    final localTaskList = await _localDataSource.getTasks();
    final nonsyncedTaskList = localTaskList.where((t) => !t.isSynced).toList();

    for (final task in nonsyncedTaskList) {
      try {
        if (task.isDeleted) {
          /// 200 here is to identify if the task is remote or local. /tasks endpoint brings 200 tasks with id 1 to 200.
          /// With real backend this is not required we just attempt to delete.
          if (task.id != null && task.id! <= 200) {
            await _remoteDataSource.deleteTodo(task.id!);
          }
          await _localDataSource.deleteTask(task.id!);
        } else if (task.id != null) {
          if (task.id! <= 200) {
            await _remoteDataSource.updateTodo(task.id!, {'completed': task.completed});
          } else {
            await _remoteDataSource.createTodo(task);
          }
          await _localDataSource.cacheTasks([task.copyWith(isSynced: true)]);
        }
      } catch (_) {
        /// Continue with next task even if one fails
      }
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> clearLocalCache() async {
    try {
      await _localDataSource.clearCache();
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  /// Helper methods that is being used more than once in code above
  ///
  List<TaskEntity> _mapToEntities(List<TaskModel> models) {
    return models.where((task) => !task.isDeleted).map((e) => e.toEntity()).toList();
  }

  /// This method exists because remote data does not have status maintained for deleted and added tasks.
  /// So we need to merge the data from local and remote to get the actual data.
  /// WE KEEP TRACK OF DATA IN LOCAL STORAGE FOR OUR CRUD OPERATIONS, AND CONSIDER IT A SOURCE OF TRUTH
  /// BUT IF WE HAVE OUR OWN BACKEND, WE CAN CUSTOMIZE IT THE WAY WE WANT SO MOST OF THESE CODE WILL BE REDUNDANT.
  List<TaskModel> _mergeTasksBetweenLocalAndRemote(List<TaskModel> remote, List<TaskModel> local) {
    final List<TaskModel> remainingLocal = List.from(local);
    final List<TaskModel> mergedFromRemote = [];

    for (var remoteTask in remote) {
      if (remoteTask.id == null) continue;

      final localIndex = remainingLocal.indexWhere((localTask) => localTask.id == remoteTask.id || (localTask.title == remoteTask.title));

      if (localIndex == -1) {
        /// New task from server - add it to the remote-sourced list
        mergedFromRemote.add(remoteTask.copyWith(isSynced: true));
      } else {
        /// Already tracked locally. We preserve the local status (completed/isDeleted).
        final localTask = remainingLocal.removeAt(localIndex);
        if (localTask.id != remoteTask.id) {
          mergedFromRemote.add(localTask.copyWith(id: remoteTask.id));
        } else {
          mergedFromRemote.add(localTask);
        }
      }
    }

    /// Sort by ID DESC (newest first). I applied this logic because /tasks result have id from range 1 to 200.
    /// and if I refresh list, newly added task went to bottom because they have id in millisecondsepoch (much greater than 200)
    remainingLocal.sort((first, second) => (second.id ?? 0));
    return [...remainingLocal, ...mergedFromRemote];
  }
}
