import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Register Dio instance to get_it to make it easy to add all our interceptors at one place
@module
abstract class NetworkModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );

    /// We can add interceptors here

    return dio;
  }
}
