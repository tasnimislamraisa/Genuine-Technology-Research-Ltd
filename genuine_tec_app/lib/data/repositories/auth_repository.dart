import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_result.dart';
import '../../core/network/dio_exceptions.dart';
import '../models/login_response.dart';

class AuthRepository {
  Future<ApiResult<LoginResponse>> login({
    required String userName,
    required String password,
    required int comId,
  }) async {
    try {
      final Response res = await ApiClient.dio.get(
        ApiConstants.login,
        queryParameters: {
          "UserName": userName,
          "Password": password,
          "ComId": comId,
        },
      );

      final data = res.data;
      if (data is Map<String, dynamic>) {
        final model = LoginResponse.fromJson(data);
        if (model.token.isEmpty) {
          return ApiResult.failure("Login failed: token not found.");
        }
        return ApiResult.success(model);
      }

      return ApiResult.failure("Unexpected login response format.");
    } on DioException catch (e) {
      return ApiResult.failure(DioExceptions.fromDioError(e));
    } catch (_) {
      return ApiResult.failure("Unexpected error during login.");
    }
  }
}
