import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    int? userId,
    int? id,
    String? title,
    @Default(false) bool completed,

    /// API supports add/delete todo but while fetching again, it always bring all todos irreapective of our changes.
    /// So we need to maintain the state of the todo in the local database. We don't need it if our backend data actually
    /// changes when we perform add/delete operations.
    @Default(false) bool isSynced,
    @Default(false) bool isDeleted,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);
}

extension TaskMapper on TaskModel {
  TaskEntity toEntity() {
    return TaskEntity(
      userId: userId,
      id: id,
      title: title,
      completed: completed,
    );
  }
}

extension TaskEntityMapper on TaskEntity {
  TaskModel toModel() {
    return TaskModel(
      userId: userId,
      id: id,
      title: title,
      completed: completed,
    );
  }

  TaskModel fromEntity() {
    return TaskModel(
      userId: userId,
      id: id,
      title: title,
      completed: completed,
    );
  }
}
