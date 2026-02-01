import 'customer.dart';

class CustomerListResponse {
  final List<Customer> customers;
  final int pageNo;
  final int pageSize;
  final bool hasMore;

  CustomerListResponse({
    required this.customers,
    required this.pageNo,
    required this.pageSize,
    required this.hasMore,
  });

  factory CustomerListResponse.fromAny(dynamic data,
      {required int pageNo, required int pageSize}) {
    List list = [];

    if (data is List) {
      list = data;
    } else if (data is Map<String, dynamic>) {
      final possible = data["CustomerList"] ??
          data["Data"] ??
          data["data"] ??
          data["Customers"];
      if (possible is List) list = possible;
    }

    final customers = list
        .whereType<Map>()
        .map((e) => Customer.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    // If returned count < pageSize, assume no more.
    final hasMore = customers.length >= pageSize;

    return CustomerListResponse(
      customers: customers,
      pageNo: pageNo,
      pageSize: pageSize,
      hasMore: hasMore,
    );
  }
}
