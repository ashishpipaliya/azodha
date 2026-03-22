import 'package:azodha/core/network/interceptors/connectivity_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Register Dio instance to get_it to make it easy to add all our interceptors at one place
@module
abstract class DioModule {
  @lazySingleton
  Dio getDio(ConnectivityInterceptor connectivityInterceptor) {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    /// We can add more interceptors here
    dio.interceptors.add(connectivityInterceptor);

    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    }
    return dio;
  }
}
