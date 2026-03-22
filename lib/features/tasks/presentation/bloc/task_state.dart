part of 'task_bloc.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.initial() = _Initial;
  const factory TaskState.loading() = _Loading;
  const factory TaskState.success(List<TaskEntity> tasks, [String? searchQuery]) = _Success;
  const factory TaskState.error(String message) = _Error;
}
