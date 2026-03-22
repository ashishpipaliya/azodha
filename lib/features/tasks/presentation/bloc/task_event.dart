part of 'task_bloc.dart';

@freezed
class TaskEvent with _$TaskEvent {
  const factory TaskEvent.fetchTasks() = _FetchTasks;
  const factory TaskEvent.addTask(TaskEntity task) = _AddTask;
  const factory TaskEvent.toggleComplete(TaskEntity task) = _ToggleComplete;
  const factory TaskEvent.deleteTask(int id) = _DeleteTask;
  const factory TaskEvent.syncTasks() = _SyncTasks;
  const factory TaskEvent.clearCache() = _ClearCache;
  const factory TaskEvent.searchTasks(String query) = _SearchTasks;
}
