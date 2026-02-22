import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  final SharedPreferences sharedPreferences;

  AuthStorage(this.sharedPreferences);

  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';

  /// Save auth state ketika user login/register
  Future<bool> saveAuthState({
    required String userId,
    required String email,
  }) async {
    try {
      await sharedPreferences.setBool(_keyIsLoggedIn, true);
      await sharedPreferences.setString(_keyUserId, userId);
      await sharedPreferences.setString(_keyUserEmail, email);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check apakah user sudah login
  bool isLoggedIn() {
    return sharedPreferences.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Get user ID
  String? getUserId() {
    return sharedPreferences.getString(_keyUserId);
  }

  /// Get user email
  String? getUserEmail() {
    return sharedPreferences.getString(_keyUserEmail);
  }

  /// Clear auth state (logout)
  Future<bool> clearAuthState() async {
    try {
      await sharedPreferences.remove(_keyIsLoggedIn);
      await sharedPreferences.remove(_keyUserId);
      await sharedPreferences.remove(_keyUserEmail);
      return true;
    } catch (e) {
      return false;
    }
  }
}
