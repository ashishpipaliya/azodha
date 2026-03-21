import 'package:azodha/features/tasks/data/models/task_model.dart';

abstract class TasksRepository {
  Future<List<TaskModel>> getTodos();
  Future<TaskModel> createTodo(TaskModel task);
  Future<TaskModel> updateTodoCompleted(int id, bool completed);
  Future<void> deleteTodo(int id);
}
