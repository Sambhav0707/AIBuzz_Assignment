import 'package:get_storage/get_storage.dart';

class GetStorageService {
  static final GetStorage _storage = GetStorage();

  // Store email and password
  static Future<void> storeCredentials(String email, String password) async {
    await _storage.write('email', email);
    await _storage.write('password', password);
  }

  // Check if credentials exist
  static bool hasCredentials() {
    return _storage.hasData('email') && _storage.hasData('password');
  }

  // Get stored email
  static String? getEmail() {
    return _storage.read('email');
  }

  // Get stored password
  static String? getPassword() {
    return _storage.read('password');
  }

  // Clear stored credentials
  static Future<void> clearCredentials() async {
    await _storage.remove('email');
    await _storage.remove('password');
  }

  // Check if provided credentials match stored ones
  static bool validateCredentials(String email, String password) {
    final storedEmail = _storage.read('email');
    final storedPassword = _storage.read('password');
    return storedEmail == email && storedPassword == password;
  }
}
