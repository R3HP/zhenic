import 'package:dio/dio.dart';
import 'package:zhenic/core/exceptions/app_exception.dart';

AppException mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
      return const NetworkException();

    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
      return const NetworkException(
        'ارتباط با سرور بیش از حد طول کشید',
      );

    case DioExceptionType.badResponse:
      return ServerException(
        e.response?.data?['message'],
      );

    default:
      return const ServerException();
  }
}