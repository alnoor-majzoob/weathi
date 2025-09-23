import 'package:dio/dio.dart';

String handleDioError(DioException e) {
  return switch (e.type) {
    DioExceptionType.connectionError => 'Please check your internet connction',
    DioExceptionType.badCertificate => 'SSL cirtifcate error',
    DioExceptionType.cancel => 'The request is canceled',
    DioExceptionType.connectionTimeout =>
      'Connection timeout, please try again',
    DioExceptionType.receiveTimeout => 'Request timeout, please try again',
    DioExceptionType.badResponse => 'Something went wrong: $e',
    DioExceptionType.unknown || _ => 'Unexpected error occured'
  };
}
