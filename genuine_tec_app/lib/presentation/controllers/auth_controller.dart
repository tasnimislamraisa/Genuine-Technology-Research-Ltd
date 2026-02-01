import 'package:get/get.dart';

import '../../core/constants/api_constants.dart';
import '../../core/services/storage_service.dart';
import '../../data/repositories/auth_repository.dart';
import '../pages/customer_list_page.dart';
import '../pages/login_page.dart';

class AuthController extends GetxController {
  final AuthRepository _repo;

  AuthController(this._repo);

  final isLoading = false.obs;

  // Prefilled default credential
  final userName = ApiConstants.defaultUserName.obs;
  final password = ApiConstants.defaultPassword.obs;
  final comId = ApiConstants.defaultComId.obs;

  bool get isLoggedIn {
    final t = StorageService.token;
    return t != null && t.isNotEmpty;
  }

  Future<void> login() async {
    isLoading.value = true;

    final result = await _repo.login(
      userName: userName.value.trim(),
      password: password.value.trim(),
      comId: comId.value,
    );

    isLoading.value = false;

    if (!result.isSuccess) {
      Get.snackbar("Login Failed", result.error ?? "Login failed.");
      return;
    }

    // Save token
    await StorageService.saveToken(result.data!.token);

    // Navigate to customers
    Get.offAll(() => const CustomerListPage());
  }

  Future<void> logout() async {
    await StorageService.clear();
    Get.offAll(() => const LoginPage());
  }
}
