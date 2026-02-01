import 'package:get_storage/get_storage.dart';

class StorageService {
  StorageService._();

  static final GetStorage _box = GetStorage();

  static const _tokenKey = "token";

  static String? get token => _box.read<String>(_tokenKey);

  static Future<void> saveToken(String token) async {
    await _box.write(_tokenKey, token);
  }

  static Future<void> clear() async {
    await _box.erase();
  }
}
