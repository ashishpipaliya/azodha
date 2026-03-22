import 'package:azodha/core/error/failures.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class TasksRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasks();
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task);
  Future<Either<Failure, TaskEntity>> updateTaskCompleted(int id, bool completed);
  Future<Either<Failure, void>> deleteTask(int id);
  Future<Either<Failure, void>> syncTasks();
  Future<Either<Failure, void>> clearLocalCache();
}
