// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:azodha/core/di/modules/connectivity_module.dart' as _i1066;
import 'package:azodha/core/di/modules/database_module.dart' as _i99;
import 'package:azodha/core/di/modules/dio_module.dart' as _i387;
import 'package:azodha/core/network/interceptors/connectivity_interceptor.dart'
    as _i632;
import 'package:azodha/core/services/connectivity_service.dart' as _i1023;
import 'package:azodha/core/services/database_service.dart' as _i999;
import 'package:azodha/features/tasks/data/datasources/tasks_local_data_source.dart'
    as _i258;
import 'package:azodha/features/tasks/data/datasources/tasks_remote_data_source.dart'
    as _i802;
import 'package:azodha/features/tasks/data/repositories/tasks_repository_impl.dart'
    as _i558;
import 'package:azodha/features/tasks/domain/repositories/tasks_repository.dart'
    as _i390;
import 'package:azodha/features/tasks/domain/usecases/tasks_usecases.dart'
    as _i250;
import 'package:azodha/features/tasks/presentation/bloc/task_bloc.dart'
    as _i354;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:sqflite/sqflite.dart' as _i779;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final databaseModule = _$DatabaseModule();
    final internetConnectionModule = _$InternetConnectionModule();
    final dioModule = _$DioModule();
    await gh.singletonAsync<_i779.Database>(
      () => databaseModule.database,
      preResolve: true,
    );
    gh.lazySingleton<_i161.InternetConnection>(
      () => internetConnectionModule.internetConnection,
    );
    gh.lazySingleton<_i1023.ConnectivityService>(
      () => _i1023.ConnectivityServiceImpl(gh<_i161.InternetConnection>()),
    );
    gh.lazySingleton<_i999.DatabaseService>(
      () => _i999.DatabaseService(gh<_i779.Database>()),
    );
    gh.factory<_i632.ConnectivityInterceptor>(
      () => _i632.ConnectivityInterceptor(gh<_i1023.ConnectivityService>()),
    );
    gh.lazySingleton<_i258.TasksLocalDataSource>(
      () => _i258.TasksLocalDataSourceImpl(gh<_i999.DatabaseService>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.getDio(gh<_i632.ConnectivityInterceptor>()),
    );
    gh.lazySingleton<_i802.TasksRemoteDataSource>(
      () => _i802.TasksRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i390.TasksRepository>(
      () => _i558.TasksRepositoryImpl(
        remoteDataSource: gh<_i802.TasksRemoteDataSource>(),
        localDataSource: gh<_i258.TasksLocalDataSource>(),
        connectivityService: gh<_i1023.ConnectivityService>(),
      ),
    );
    gh.lazySingleton<_i250.GetTasksUseCase>(
      () => _i250.GetTasksUseCase(gh<_i390.TasksRepository>()),
    );
    gh.lazySingleton<_i250.AddTaskUseCase>(
      () => _i250.AddTaskUseCase(gh<_i390.TasksRepository>()),
    );
    gh.lazySingleton<_i250.ToggleTaskCompleteUseCase>(
      () => _i250.ToggleTaskCompleteUseCase(gh<_i390.TasksRepository>()),
    );
    gh.lazySingleton<_i250.DeleteTaskUseCase>(
      () => _i250.DeleteTaskUseCase(gh<_i390.TasksRepository>()),
    );
    gh.lazySingleton<_i250.SyncTasksUseCase>(
      () => _i250.SyncTasksUseCase(gh<_i390.TasksRepository>()),
    );
    gh.lazySingleton<_i250.ClearCacheUseCase>(
      () => _i250.ClearCacheUseCase(gh<_i390.TasksRepository>()),
    );
    gh.factory<_i354.TaskBloc>(
      () => _i354.TaskBloc(
        gh<_i250.GetTasksUseCase>(),
        gh<_i250.AddTaskUseCase>(),
        gh<_i250.ToggleTaskCompleteUseCase>(),
        gh<_i250.DeleteTaskUseCase>(),
        gh<_i250.SyncTasksUseCase>(),
        gh<_i250.ClearCacheUseCase>(),
        gh<_i1023.ConnectivityService>(),
      ),
    );
    return this;
  }
}

class _$DatabaseModule extends _i99.DatabaseModule {}

class _$InternetConnectionModule extends _i1066.InternetConnectionModule {}

class _$DioModule extends _i387.DioModule {}
