class TaskEntity {
  final int? userId;
  final int? id;
  final String? title;
  final bool completed;

  const TaskEntity({this.userId, this.id, this.title, this.completed = false});

  TaskEntity copyWith({required bool completed}) {
    return TaskEntity(
      userId: userId,
      id: id,
      title: title,
      completed: completed,
    );
  }
}
