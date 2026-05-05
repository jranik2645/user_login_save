import 'package:get_storage/get_storage.dart';

class StorageUtils {
  static final _storage = GetStorage();
  static final _loginkey = "loginkey";

  static bool isFirstTimeLogin() {
    return _storage.read(_loginkey) ?? true;
  }

  static void setLoignData(bool value) {
    _storage.write(_loginkey, value);
  }
}
