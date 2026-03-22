import 'dart:async';
import 'package:azodha/core/services/connectivity_service.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/domain/usecases/tasks_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

part 'task_event.dart';
part 'task_state.dart';
part 'task_bloc.freezed.dart';

@injectable
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasksUseCase _getTasksUseCase;
  final AddTaskUseCase _addTaskUseCase;
  final ToggleTaskCompleteUseCase _toggleTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;
  final SyncTasksUseCase _syncTasksUseCase;
  final ClearCacheUseCase _clearCacheUseCase;
  final ConnectivityService _connectivityService;
  StreamSubscription? _connectivitySubscription;

  TaskBloc(
    this._getTasksUseCase,
    this._addTaskUseCase,
    this._toggleTaskUseCase,
    this._deleteTaskUseCase,
    this._syncTasksUseCase,
    this._clearCacheUseCase,
    this._connectivityService,
  ) : super(const _Initial()) {
    on<_FetchTasks>(_onFetchTasks);
    on<_AddTask>(_onAddTask);
    on<_ToggleComplete>(_onToggleComplete);
    on<_DeleteTask>(_onDeleteTask);
    on<_SyncTasks>(_onSyncTasks);
    on<_ClearCache>(_onClearCache);

    _connectivitySubscription = _connectivityService.onStatusChange.listen((status) {
      if (status == InternetStatus.connected) {
        add(const TaskEvent.syncTasks());
      }
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }

  /// Fetch tasks
  ///
  Future<void> _onFetchTasks(_FetchTasks event, Emitter<TaskState> emit) async {
    /// Show loading only for the first time. Next time show previous data
    if (state is! _Success) emit(const TaskState.loading());

    final result = await _getTasksUseCase();
    result.fold((failure) => emit(TaskState.error(failure.message)), (tasks) => emit(TaskState.success(tasks)));
  }

  /// Add task
  ///
  Future<void> _onAddTask(_AddTask event, Emitter<TaskState> emit) async {
    final tasks = state is _Success ? (state as _Success).tasks : <TaskEntity>[];
    final result = await _addTaskUseCase(event.task);
    result.fold((failure) => emit(TaskState.error(failure.message)), (newTask) => emit(TaskState.success([newTask, ...tasks])));
  }

  /// Mark task completed/not completed
  ///
  Future<void> _onToggleComplete(_ToggleComplete event, Emitter<TaskState> emit) async {
    final tasks = state is _Success ? (state as _Success).tasks : <TaskEntity>[];

    final updatedTask = event.task.copyWith(completed: !event.task.completed);
    final updatedTaskList = tasks.map((t) => t.id == event.task.id ? updatedTask : t).toList();
    emit(TaskState.success(updatedTaskList));

    final result = await _toggleTaskUseCase(updatedTask);

    result.fold(
      (failure) {
        emit(TaskState.error(failure.message));
        emit(TaskState.success(tasks));
      },
      (_) {
        /// For error, just revert the state like above and do nothing here in success
      },
    );
  }

  /// Delete task
  Future<void> _onDeleteTask(_DeleteTask event, Emitter<TaskState> emit) async {
    final tasks = state is _Success ? (state as _Success).tasks : <TaskEntity>[];

    final updatedTaskList = tasks.where((t) => t.id != event.id).toList();
    emit(TaskState.success(updatedTaskList));

    final result = await _deleteTaskUseCase(event.id);

    result.fold(
      (failure) {
        emit(TaskState.error(failure.message));
        emit(TaskState.success(tasks));
      },
      (_) {
        /// For error, just revert the state like above and do nothing here in success
      },
    );
  }

  /// Sync tasks with backend
  Future<void> _onSyncTasks(_SyncTasks event, Emitter<TaskState> emit) async {
    await _syncTasksUseCase();
  }

  /// Clear all local cache
  Future<void> _onClearCache(_ClearCache event, Emitter<TaskState> emit) async {
    final result = await _clearCacheUseCase();
    result.fold((failure) => emit(TaskState.error(failure.message)), (_) {
      // After clearing cache, fetch tasks again from remote
      add(const TaskEvent.fetchTasks());
    });
  }
}
