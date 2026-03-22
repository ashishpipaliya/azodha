import 'package:dio/dio.dart';

class Failure {
  final String message;
  const Failure(this.message);
}

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server Error']);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No Internet Connection']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache Error']);
}

class ErrorHandler {
  ErrorHandler._();

  static Failure handleException(dynamic error) {
    if (error is Failure) return error;

    if (error is ServerException || error is NetworkException || error is CacheException) {
      return Failure(error.message);
    } 
    
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout || 
          error.type == DioExceptionType.sendTimeout || 
          error.type == DioExceptionType.receiveTimeout) {
        return const Failure('Connection timeout');
      }
      if (error.type == DioExceptionType.badResponse) {
        return Failure(error.message ?? 'Server error');
      }
      return Failure(error.message ?? 'Network error');
    }

    return Failure(error.toString());
  }
}
