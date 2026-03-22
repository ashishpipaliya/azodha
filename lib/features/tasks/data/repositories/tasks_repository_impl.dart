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
      final remoteModels = await _remoteDataSource.getTodos();

      /// We need to keep track of locally modified tasks because backend does not maintain status for deleted, completed and added tasks.
      final mergedModels = _mergeTasksBetweenLocalAndRemote(remoteModels, localTaskList);

      /// Refresh data in local storage
      await _localDataSource.cacheTasks(mergedModels);
      return Right(_mapToEntities(mergedModels));
    } catch (e) {
      if (localTaskList.isNotEmpty) return Right(_mapToEntities(localTaskList));
      return Left(ErrorHandler.handleException(e));
    }
  }

  /// Add task
  ///
  @override
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task) async {
    final localId = DateTime.now().millisecondsSinceEpoch;
    final modelToSave = task.toModel().copyWith(id: localId, isSynced: false);

    final localTaskList = await _localDataSource.getTasks();
    await _localDataSource.cacheTasks([modelToSave, ...localTaskList]);

    try {
      await _remoteDataSource.createTodo(task.fromEntity());
      final updatedLocalModels = (await _localDataSource.getTasks()).map((t) {
        return t.id == localId ? t.copyWith(isSynced: true) : t;
      }).toList();
      await _localDataSource.cacheTasks(updatedLocalModels);
      return Right(modelToSave.copyWith(isSynced: true).toEntity());
    } catch (e) {
      return Right(modelToSave.toEntity());
    }
  }

  /// Update task completed/not-completed
  ///
  @override
  Future<Either<Failure, TaskEntity>> updateTaskCompleted(int id, bool completed) async {
    final localTaskList = await _localDataSource.getTasks();
    final updatedList = localTaskList.map((t) => t.id == id ? t.copyWith(completed: completed, isSynced: false) : t).toList();
    await _localDataSource.cacheTasks(updatedList);
    final updatedTask = updatedList.firstWhere((t) => t.id == id);

    try {
      await _remoteDataSource.updateTodo(id, {'completed': completed});
      final finalModels = (await _localDataSource.getTasks()).map((t) => t.id == id ? t.copyWith(isSynced: true) : t).toList();
      await _localDataSource.cacheTasks(finalModels);
      return Right(updatedTask.copyWith(isSynced: true).toEntity());
    } catch (e) {
      return Right(updatedTask.toEntity());
    }
  }

  /// Delete task
  ///
  @override
  Future<Either<Failure, void>> deleteTask(int id) async {
    final localTaskList = await _localDataSource.getTasks();
    final updatedList = localTaskList.map((t) => t.id == id ? t.copyWith(isDeleted: true, isSynced: false) : t).toList();
    await _localDataSource.cacheTasks(updatedList);

    try {
      await _remoteDataSource.deleteTodo(id);
      final finalModels = (await _localDataSource.getTasks()).where((t) => t.id != id).toList();
      await _localDataSource.cacheTasks(finalModels);
    } catch (e) {}
    return const Right(null);
  }

  /// Sync task when connection is restored
  ///
  @override
  Future<Either<Failure, void>> syncTasks() async {
    if (!(await _connectivityService.isConnected)) {
      return const Left(Failure("Offline: sync deferred"));
    }

    final localTaskList = await _localDataSource.getTasks();
    final nonsyncedTaskList = localTaskList.where((t) => !t.isSynced).toList();

    for (final task in nonsyncedTaskList) {
      try {
        if (task.isDeleted) {
          if (task.id != null && task.id! <= 200) {
            await _remoteDataSource.deleteTodo(task.id!);
          }
          final remaining = (await _localDataSource.getTasks()).where((t) => t.id != task.id).toList();
          await _localDataSource.cacheTasks(remaining);
        } else if (task.id != null && task.id! > 200) {
          await _remoteDataSource.createTodo(task);
          final updated = (await _localDataSource.getTasks()).map((t) {
            return t.id == task.id ? t.copyWith(isSynced: true) : t;
          }).toList();
          await _localDataSource.cacheTasks(updated);
        } else if (task.id != null) {
          await _remoteDataSource.updateTodo(task.id!, {'completed': task.completed});
          final updated = (await _localDataSource.getTasks()).map((t) {
            return t.id == task.id ? t.copyWith(isSynced: true) : t;
          }).toList();
          await _localDataSource.cacheTasks(updated);
        }
      } catch (_) {}
    }
    return const Right(null);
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
    final Map<int, TaskModel> taskMap = {
      for (var task in local)
        if (task.id != null) task.id!: task,
    };

    for (var task in remote) {
      if (task.id != null && !taskMap.containsKey(task.id)) {
        taskMap[task.id!] = task.copyWith(isSynced: true);
      }
    }

    return taskMap.values.toList();
  }
}
