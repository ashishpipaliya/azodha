import 'package:azodha/features/tasks/data/datasources/tasks_remote_data_source.dart';
import 'package:azodha/features/tasks/data/models/task_model.dart';
import 'package:azodha/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TasksRepository)
class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource _remoteDataSource;

  TasksRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<TaskModel>> getTodos() async {
    try {
      return await _remoteDataSource.getTodos();
    } on DioException catch (e) {
      throw Exception('Failed to load todos: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  @override
  Future<TaskModel> createTodo(TaskModel task) async {
    try {
      return await _remoteDataSource.createTodo(task);
    } on DioException catch (e) {
      throw Exception('Failed to create todo: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  @override
  Future<TaskModel> updateTodoCompleted(int id, bool completed) async {
    try {
      return await _remoteDataSource.updateTodo(id, {'completed': completed});
    } on DioException catch (e) {
      throw Exception('Failed to update todo: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  @override
  Future<void> deleteTodo(int id) async {
    try {
      await _remoteDataSource.deleteTodo(id);
    } on DioException catch (e) {
      throw Exception('Failed to delete todo: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
