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

  @GET("/todos")
  Future<List<TaskModel>> getTodos();

  @POST("/todos")
  Future<TaskModel> createTodo(@Body() TaskModel task);

  @PATCH("/todos/{id}")
  Future<TaskModel> updateTodo(
    @Path("id") int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE("/todos/{id}")
  Future<void> deleteTodo(@Path("id") int id);
}
