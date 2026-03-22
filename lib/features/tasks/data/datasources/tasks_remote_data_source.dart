import 'package:azodha/core/network/api_constants.dart';
import 'package:azodha/features/tasks/data/models/task_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'tasks_remote_data_source.g.dart';

@lazySingleton
@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class TasksRemoteDataSource {
  @factoryMethod
  factory TasksRemoteDataSource(Dio dio) = _TasksRemoteDataSource;

  @GET(ApiConstants.todos)
  Future<List<TaskModel>> getTodos();

  @POST(ApiConstants.todos)
  Future<TaskModel> createTodo(@Body() TaskModel task);

  @PATCH(ApiConstants.todoById)
  Future<TaskModel> updateTodo(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.todoById)
  Future<void> deleteTodo(@Path("id") int id);
}
