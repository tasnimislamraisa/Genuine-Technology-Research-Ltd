import 'package:get/get.dart';

import '../core/services/storage_service.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/customer_repository.dart';
import '../presentation/controllers/auth_controller.dart';
import '../presentation/controllers/customer_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Repositories
    Get.lazyPut(() => AuthRepository(), fenix: true);
    Get.lazyPut(() => CustomerRepository(), fenix: true);

    // Controllers
    Get.lazyPut(() => AuthController(Get.find<AuthRepository>()), fenix: true);

    Get.lazyPut(() => CustomerController(Get.find<CustomerRepository>()),
        fenix: true);
  }
}

bool hasToken() {
  final t = StorageService.token;
  return t != null && t.isNotEmpty;
}
