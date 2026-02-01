import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_strings.dart';
import '../controllers/auth_controller.dart';
import '../controllers/customer_controller.dart';
import '../widgets/empty_state.dart';
import '../widgets/loading_view.dart';
import 'customer_details_page.dart';

class CustomerListPage extends StatefulWidget {
  const CustomerListPage({super.key});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();
}

class _CustomerListPageState extends State<CustomerListPage> {
  final auth = Get.find<AuthController>();
  final controller = Get.find<CustomerController>();

  final searchCtrl = TextEditingController();
  final hasText = false.obs;

  @override
  void initState() {
    super.initState();
    searchCtrl.addListener(() {
      hasText.value = searchCtrl.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  void _search() => controller.applySearch(searchCtrl.text.trim());

  void _clearSearch() {
    searchCtrl.clear();
    controller.applySearch(""); // reset to first page
  }

  String _initialLetter(String name) {
    final n = name.trim();
    if (n.isEmpty) return "?";
    return n[0].toUpperCase();
  }

  bool _isActive(double balance) => balance > 0;

  Widget _activePill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7EF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "Active",
        style: TextStyle(
          color: Color(0xFF1E7B3A),
          fontWeight: FontWeight.w600,
          fontSize: 12.5,
        ),
      ),
    );
  }

  Widget _letterAvatar(String letter) {
    return Container(
      color: const Color(0xFFF0F0F0),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: Color(0xFF555555),
        ),
      ),
    );
  }

  Widget _customerCard({
    required String name,
    required String subtitle,
    required String imageUrl,
    required bool showActive,
    required VoidCallback onTap,
  }) {
    final initial = _initialLetter(name);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE6E6E6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar: image else letter
            SizedBox(
              height: 46,
              width: 46,
              child: ClipOval(
                child: imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => const Center(
                          child: SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (_, __, ___) => _letterAvatar(initial),
                      )
                    : _letterAvatar(initial),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name.isEmpty ? "Unnamed Customer" : name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle.isEmpty ? "N/A" : subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF777777),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            if (showActive) _activePill(),
          ],
        ),
      ),
    );
  }

  Widget _paginationBubble() {
    return Obx(() {
      final page = controller.pageNo.value;
      final canPrev = page > 1 && !controller.isLoading.value;
      final canNext = controller.hasMore.value && !controller.isLoading.value;

      if (controller.customers.isEmpty) return const SizedBox.shrink();

      return Positioned(
        right: 16,
        bottom: 110,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.78),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _navBtn(
                    icon: Icons.chevron_left,
                    enabled: canPrev,
                    onTap: controller.prevPage,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "$page",
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _navBtn(
                    icon: Icons.chevron_right,
                    enabled: canNext,
                    onTap: controller.nextPage,
                    loading: controller.isLoading.value,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _navBtn({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
    bool loading = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: enabled ? onTap : null,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color:
              enabled ? const Color(0xFF111111) : Colors.grey.withOpacity(0.25),
        ),
        child: Center(
          child: loading && icon == Icons.chevron_right
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Icon(icon, size: 28, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: const Text(
          "Clients",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.logout,
            onPressed: auth.logout,
            icon: const Icon(Icons.logout, color: Color(0xFF1A1A1A)),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                child: Obx(
                  () => TextField(
                    controller: searchCtrl,
                    decoration: InputDecoration(
                      hintText: "Search client...",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: hasText.value
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: _clearSearch,
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                      ),
                    ),
                    onSubmitted: (_) => _search(),
                  ),
                ),
              ),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value &&
                      controller.customers.isEmpty) {
                    return const LoadingView();
                  }

                  if (controller.customers.isEmpty) {
                    return const EmptyState(
                      title: "No Data",
                      subtitle: AppStrings.noCustomers,
                    );
                  }

                  // SORT A → Z (by name) before showing in UI
                  final sorted = controller.customers.toList()
                    ..sort((a, b) {
                      final an = (a.name ?? "").trim().toLowerCase();
                      final bn = (b.name ?? "").trim().toLowerCase();
                      return an.compareTo(bn);
                    });

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(14, 6, 14, 120),
                    itemCount: sorted.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final c = sorted[index];

                      final subtitle = c.phone.isNotEmpty
                          ? c.phone
                          : (c.email.isNotEmpty ? c.email : "Customer");

                      return _customerCard(
                        name: c.name,
                        subtitle: subtitle,
                        imageUrl: c.imageUrl,
                        showActive: _isActive(c.balance),
                        onTap: () =>
                            Get.to(() => CustomerDetailsPage(customer: c)),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
          _paginationBubble(),
        ],
      ),
    );
  }
}
