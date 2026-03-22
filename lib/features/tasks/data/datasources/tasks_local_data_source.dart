import 'dart:convert';
import 'package:azodha/core/services/database_service.dart';
import 'package:azodha/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';

abstract class TasksLocalDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> cacheTasks(List<TaskModel> tasks);
}

const cachedTasksKey = 'CACHED_TASKS';
const tasksBox = 'tasks_box';

@LazySingleton(as: TasksLocalDataSource)
class TasksLocalDataSourceImpl implements TasksLocalDataSource {
  final HiveService _hiveService;

  TasksLocalDataSourceImpl(this._hiveService);

  @override
  Future<List<TaskModel>> getTasks() async {
    final jsonString = await _hiveService.get<String>(tasksBox, cachedTasksKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    final jsonList = tasks.map((e) => e.toJson()).toList();
    await _hiveService.put<String>(
      tasksBox,
      cachedTasksKey,
      jsonEncode(jsonList),
    );
  }
}
