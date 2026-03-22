import 'package:azodha/core/error/failures.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// I'll create separate usecase files for each usecase if project is complex
/// For now I'll create a single file to include all usecases
@lazySingleton
class GetTasksUseCase {
  final TasksRepository repository;
  GetTasksUseCase(this.repository);

  Future<Either<Failure, List<TaskEntity>>> call() {
    return repository.getTasks();
  }
}

@lazySingleton
class AddTaskUseCase {
  final TasksRepository repository;
  AddTaskUseCase(this.repository);

  Future<Either<Failure, TaskEntity>> call(TaskEntity params) {
    return repository.createTask(params);
  }
}

@lazySingleton
class ToggleTaskCompleteUseCase {
  final TasksRepository repository;
  ToggleTaskCompleteUseCase(this.repository);

  Future<Either<Failure, TaskEntity>> call(TaskEntity params) {
    return repository.updateTaskCompleted(params.id ?? 0, params.completed);
  }
}

@lazySingleton
class DeleteTaskUseCase {
  final TasksRepository repository;
  DeleteTaskUseCase(this.repository);

  Future<Either<Failure, void>> call(int params) {
    return repository.deleteTask(params);
  }
}

@lazySingleton
class SyncTasksUseCase {
  final TasksRepository repository;
  SyncTasksUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.syncTasks();
  }
}

@lazySingleton
class ClearCacheUseCase {
  final TasksRepository repository;
  ClearCacheUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.clearLocalCache();
  }
}
