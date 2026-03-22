// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent()';
}


}

/// @nodoc
class $TaskEventCopyWith<$Res>  {
$TaskEventCopyWith(TaskEvent _, $Res Function(TaskEvent) __);
}


/// Adds pattern-matching-related methods to [TaskEvent].
extension TaskEventPatterns on TaskEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchTasks value)?  fetchTasks,TResult Function( _AddTask value)?  addTask,TResult Function( _ToggleComplete value)?  toggleComplete,TResult Function( _DeleteTask value)?  deleteTask,TResult Function( _SyncTasks value)?  syncTasks,TResult Function( _ClearCache value)?  clearCache,TResult Function( _SearchTasks value)?  searchTasks,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchTasks() when fetchTasks != null:
return fetchTasks(_that);case _AddTask() when addTask != null:
return addTask(_that);case _ToggleComplete() when toggleComplete != null:
return toggleComplete(_that);case _DeleteTask() when deleteTask != null:
return deleteTask(_that);case _SyncTasks() when syncTasks != null:
return syncTasks(_that);case _ClearCache() when clearCache != null:
return clearCache(_that);case _SearchTasks() when searchTasks != null:
return searchTasks(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchTasks value)  fetchTasks,required TResult Function( _AddTask value)  addTask,required TResult Function( _ToggleComplete value)  toggleComplete,required TResult Function( _DeleteTask value)  deleteTask,required TResult Function( _SyncTasks value)  syncTasks,required TResult Function( _ClearCache value)  clearCache,required TResult Function( _SearchTasks value)  searchTasks,}){
final _that = this;
switch (_that) {
case _FetchTasks():
return fetchTasks(_that);case _AddTask():
return addTask(_that);case _ToggleComplete():
return toggleComplete(_that);case _DeleteTask():
return deleteTask(_that);case _SyncTasks():
return syncTasks(_that);case _ClearCache():
return clearCache(_that);case _SearchTasks():
return searchTasks(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchTasks value)?  fetchTasks,TResult? Function( _AddTask value)?  addTask,TResult? Function( _ToggleComplete value)?  toggleComplete,TResult? Function( _DeleteTask value)?  deleteTask,TResult? Function( _SyncTasks value)?  syncTasks,TResult? Function( _ClearCache value)?  clearCache,TResult? Function( _SearchTasks value)?  searchTasks,}){
final _that = this;
switch (_that) {
case _FetchTasks() when fetchTasks != null:
return fetchTasks(_that);case _AddTask() when addTask != null:
return addTask(_that);case _ToggleComplete() when toggleComplete != null:
return toggleComplete(_that);case _DeleteTask() when deleteTask != null:
return deleteTask(_that);case _SyncTasks() when syncTasks != null:
return syncTasks(_that);case _ClearCache() when clearCache != null:
return clearCache(_that);case _SearchTasks() when searchTasks != null:
return searchTasks(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchTasks,TResult Function( TaskEntity task)?  addTask,TResult Function( TaskEntity task)?  toggleComplete,TResult Function( int id)?  deleteTask,TResult Function()?  syncTasks,TResult Function()?  clearCache,TResult Function( String query)?  searchTasks,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchTasks() when fetchTasks != null:
return fetchTasks();case _AddTask() when addTask != null:
return addTask(_that.task);case _ToggleComplete() when toggleComplete != null:
return toggleComplete(_that.task);case _DeleteTask() when deleteTask != null:
return deleteTask(_that.id);case _SyncTasks() when syncTasks != null:
return syncTasks();case _ClearCache() when clearCache != null:
return clearCache();case _SearchTasks() when searchTasks != null:
return searchTasks(_that.query);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchTasks,required TResult Function( TaskEntity task)  addTask,required TResult Function( TaskEntity task)  toggleComplete,required TResult Function( int id)  deleteTask,required TResult Function()  syncTasks,required TResult Function()  clearCache,required TResult Function( String query)  searchTasks,}) {final _that = this;
switch (_that) {
case _FetchTasks():
return fetchTasks();case _AddTask():
return addTask(_that.task);case _ToggleComplete():
return toggleComplete(_that.task);case _DeleteTask():
return deleteTask(_that.id);case _SyncTasks():
return syncTasks();case _ClearCache():
return clearCache();case _SearchTasks():
return searchTasks(_that.query);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchTasks,TResult? Function( TaskEntity task)?  addTask,TResult? Function( TaskEntity task)?  toggleComplete,TResult? Function( int id)?  deleteTask,TResult? Function()?  syncTasks,TResult? Function()?  clearCache,TResult? Function( String query)?  searchTasks,}) {final _that = this;
switch (_that) {
case _FetchTasks() when fetchTasks != null:
return fetchTasks();case _AddTask() when addTask != null:
return addTask(_that.task);case _ToggleComplete() when toggleComplete != null:
return toggleComplete(_that.task);case _DeleteTask() when deleteTask != null:
return deleteTask(_that.id);case _SyncTasks() when syncTasks != null:
return syncTasks();case _ClearCache() when clearCache != null:
return clearCache();case _SearchTasks() when searchTasks != null:
return searchTasks(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _FetchTasks implements TaskEvent {
  const _FetchTasks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.fetchTasks()';
}


}




/// @nodoc


class _AddTask implements TaskEvent {
  const _AddTask(this.task);
  

 final  TaskEntity task;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddTaskCopyWith<_AddTask> get copyWith => __$AddTaskCopyWithImpl<_AddTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddTask&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TaskEvent.addTask(task: $task)';
}


}

/// @nodoc
abstract mixin class _$AddTaskCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$AddTaskCopyWith(_AddTask value, $Res Function(_AddTask) _then) = __$AddTaskCopyWithImpl;
@useResult
$Res call({
 TaskEntity task
});




}
/// @nodoc
class __$AddTaskCopyWithImpl<$Res>
    implements _$AddTaskCopyWith<$Res> {
  __$AddTaskCopyWithImpl(this._self, this._then);

  final _AddTask _self;
  final $Res Function(_AddTask) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_AddTask(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskEntity,
  ));
}


}

/// @nodoc


class _ToggleComplete implements TaskEvent {
  const _ToggleComplete(this.task);
  

 final  TaskEntity task;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleCompleteCopyWith<_ToggleComplete> get copyWith => __$ToggleCompleteCopyWithImpl<_ToggleComplete>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleComplete&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TaskEvent.toggleComplete(task: $task)';
}


}

/// @nodoc
abstract mixin class _$ToggleCompleteCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$ToggleCompleteCopyWith(_ToggleComplete value, $Res Function(_ToggleComplete) _then) = __$ToggleCompleteCopyWithImpl;
@useResult
$Res call({
 TaskEntity task
});




}
/// @nodoc
class __$ToggleCompleteCopyWithImpl<$Res>
    implements _$ToggleCompleteCopyWith<$Res> {
  __$ToggleCompleteCopyWithImpl(this._self, this._then);

  final _ToggleComplete _self;
  final $Res Function(_ToggleComplete) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_ToggleComplete(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskEntity,
  ));
}


}

/// @nodoc


class _DeleteTask implements TaskEvent {
  const _DeleteTask(this.id);
  

 final  int id;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteTaskCopyWith<_DeleteTask> get copyWith => __$DeleteTaskCopyWithImpl<_DeleteTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteTask&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'TaskEvent.deleteTask(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteTaskCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$DeleteTaskCopyWith(_DeleteTask value, $Res Function(_DeleteTask) _then) = __$DeleteTaskCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteTaskCopyWithImpl<$Res>
    implements _$DeleteTaskCopyWith<$Res> {
  __$DeleteTaskCopyWithImpl(this._self, this._then);

  final _DeleteTask _self;
  final $Res Function(_DeleteTask) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteTask(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SyncTasks implements TaskEvent {
  const _SyncTasks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.syncTasks()';
}


}




/// @nodoc


class _ClearCache implements TaskEvent {
  const _ClearCache();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearCache);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.clearCache()';
}


}




/// @nodoc


class _SearchTasks implements TaskEvent {
  const _SearchTasks(this.query);
  

 final  String query;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchTasksCopyWith<_SearchTasks> get copyWith => __$SearchTasksCopyWithImpl<_SearchTasks>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchTasks&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'TaskEvent.searchTasks(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchTasksCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$SearchTasksCopyWith(_SearchTasks value, $Res Function(_SearchTasks) _then) = __$SearchTasksCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchTasksCopyWithImpl<$Res>
    implements _$SearchTasksCopyWith<$Res> {
  __$SearchTasksCopyWithImpl(this._self, this._then);

  final _SearchTasks _self;
  final $Res Function(_SearchTasks) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchTasks(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TaskState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskState()';
}


}

/// @nodoc
class $TaskStateCopyWith<$Res>  {
$TaskStateCopyWith(TaskState _, $Res Function(TaskState) __);
}


/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<TaskEntity> tasks,  String? searchQuery)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.tasks,_that.searchQuery);case _Error() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<TaskEntity> tasks,  String? searchQuery)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.tasks,_that.searchQuery);case _Error():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<TaskEntity> tasks,  String? searchQuery)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.tasks,_that.searchQuery);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements TaskState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskState.initial()';
}


}




/// @nodoc


class _Loading implements TaskState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskState.loading()';
}


}




/// @nodoc


class _Success implements TaskState {
  const _Success(final  List<TaskEntity> tasks, [this.searchQuery]): _tasks = tasks;
  

 final  List<TaskEntity> _tasks;
 List<TaskEntity> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  String? searchQuery;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&const DeepCollectionEquality().equals(other._tasks, _tasks)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tasks),searchQuery);

@override
String toString() {
  return 'TaskState.success(tasks: $tasks, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 List<TaskEntity> tasks, String? searchQuery
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tasks = null,Object? searchQuery = freezed,}) {
  return _then(_Success(
null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskEntity>,freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Error implements TaskState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TaskState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
