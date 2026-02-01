import 'package:get/get.dart';

import '../../data/models/customer.dart';
import '../../data/repositories/customer_repository.dart';

class CustomerController extends GetxController {
  final CustomerRepository _repo;

  CustomerController(this._repo);

  /// Customer list for the CURRENT PAGE ONLY
  final customers = <Customer>[].obs;

  /// UI State
  final isLoading = false.obs;

  /// Pagination State
  final pageNo = 1.obs;
  final hasMore = true.obs;

  /// Search
  final searchQuery = "".obs;

  final int pageSize = 15;

  @override
  void onInit() {
    super.onInit();
    loadFirstPage(); // loads first 15 customers
  }

  /// Load first page (page 1)
  Future<void> loadFirstPage() async {
    pageNo.value = 1;
    await _fetchPage(1);
  }

  /// Load a specific page (replaces list with that page results)
  Future<void> _fetchPage(int page) async {
    if (page < 1) return;
    if (isLoading.value) return;

    isLoading.value = true;

    final result = await _repo.fetchCustomers(
        searchQuery: searchQuery.value,
        pageNo: page,
        pageSize: pageSize,
        sortBy: "Name");

    isLoading.value = false;

    if (!result.isSuccess) {
      Get.snackbar("Error", result.error ?? "Failed to load customers.");
      return;
    }

    /// Replace list with new page data
    customers.assignAll(result.data!.customers);

    /// Update page number
    pageNo.value = page;

    /// If returned less than pageSize, assume no more pages
    hasMore.value = result.data!.hasMore;
  }

  ///  NEXT button -> loads next 15 customers
  Future<void> nextPage() async {
    if (!hasMore.value) return;
    final next = pageNo.value + 1;
    await _fetchPage(next);
  }

  /// PREV button -> loads previous 15 customers
  Future<void> prevPage() async {
    if (pageNo.value <= 1) return;
    final prev = pageNo.value - 1;
    await _fetchPage(prev);
  }

  /// Search resets to page 1
  void applySearch(String q) {
    searchQuery.value = q.trim();
    loadFirstPage();
  }
}
