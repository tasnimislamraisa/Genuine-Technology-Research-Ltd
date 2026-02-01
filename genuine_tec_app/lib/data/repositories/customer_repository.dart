import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_result.dart';
import '../../core/network/dio_exceptions.dart';
import '../models/customer_list_response.dart';

class CustomerRepository {
  Future<ApiResult<CustomerListResponse>> fetchCustomers({
    required String searchQuery,
    required int pageNo,
    required int pageSize,
    String sortBy = "Name",
  }) async {
    try {
      final Response res = await ApiClient.dio.get(
        ApiConstants.customerList,
        queryParameters: {
          "searchquery": searchQuery,
          "pageNo": pageNo,
          "pageSize": pageSize,
          "SortyBy": sortBy,
        },
      );

      final parsed = CustomerListResponse.fromAny(
        res.data,
        pageNo: pageNo,
        pageSize: pageSize,
      );

      return ApiResult.success(parsed);
    } on DioException catch (e) {
      return ApiResult.failure(DioExceptions.fromDioError(e));
    } catch (_) {
      return ApiResult.failure("Failed to load customers.");
    }
  }
}
