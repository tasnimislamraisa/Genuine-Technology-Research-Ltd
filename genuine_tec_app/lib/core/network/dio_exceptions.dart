import 'package:dio/dio.dart';

import '../constants/app_strings.dart';

class DioExceptions {
  DioExceptions._();

  static String fromDioError(DioException e) {
    // Network / timeout
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return "Request timeout. Please try again.";
    }

    // No internet / connection issue
    if (e.type == DioExceptionType.connectionError) {
      return AppStrings.noInternet;
    }

    // Server response errors
    final statusCode = e.response?.statusCode;

    if (statusCode == 401 || statusCode == 403) {
      return AppStrings.unauthorized;
    }

    final data = e.response?.data;
    if (data is Map && data["message"] is String) {
      return data["message"];
    }

    return AppStrings.somethingWentWrong;
  }
}
