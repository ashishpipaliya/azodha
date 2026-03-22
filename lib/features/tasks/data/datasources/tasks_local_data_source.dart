import 'package:azodha/core/services/database_service.dart';
import 'package:azodha/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';

abstract class TasksLocalDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<void> deleteTask(int id);
  Future<void> clearCache();
}

const String _tasksTable = 'tasks';

@LazySingleton(as: TasksLocalDataSource)
class TasksLocalDataSourceImpl implements TasksLocalDataSource {
  final DatabaseService _databaseService;

  TasksLocalDataSourceImpl(this._databaseService);

  @override
  Future<List<TaskModel>> getTasks() async {
    final List<Map<String, dynamic>> rawList = await _databaseService.query(_tasksTable);

    return rawList.map((item) {
      final map = Map<String, dynamic>.from(item);
      map['completed'] = map['completed'] == 1;
      map['isSynced'] = map['isSynced'] == 1;
      map['isDeleted'] = map['isDeleted'] == 1;
      return TaskModel.fromJson(map);
    }).toList();
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    if (tasks.isEmpty) return;

    final List<Map<String, dynamic>> valuesList = tasks.map((task) {
      final json = task.toJson();
      json['completed'] = task.completed ? 1 : 0;
      json['isSynced'] = task.isSynced ? 1 : 0;
      json['isDeleted'] = task.isDeleted ? 1 : 0;
      return json;
    }).toList();

    await _databaseService.insertAll(_tasksTable, valuesList);
  }

  @override
  Future<void> deleteTask(int id) async {
    await _databaseService.delete(_tasksTable, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> clearCache() async {
    await _databaseService.clearTable(_tasksTable);
  }
}
