import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static late SharedPreferences _preferences;
  static const _emailController = 'email';
  static const _passwordController = 'password';
  static const _access_token = 'access_token';
  static const _refresh_token = 'refresh_token';

  /// Initializes the shared preferences instance. Must be called before using any other methods.
  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();

  /// Saves the user's email to shared preferences.
  static Future<bool> saveEmail(String emailValue) async {
    await _preferences.setString(_emailController, emailValue);
    return false;
  }

  /// Saves the user's password to shared preferences.
  static Future<bool> savePassword(int passwordValue) =>
      _preferences.setInt(_passwordController, passwordValue);

  /// Saves the user's access_token to shared preferences.
  static Future<bool> saveAccess_Token(String access_tokenValue) async {
    await _preferences.setString(_access_token, access_tokenValue);
    return false;
  }

  /// Saves the user'refresh_token to shared preferences.
  static Future<bool> saveRefresh_Token(String refresh_tokenValue) async {
    await _preferences.setString(_refresh_token, refresh_tokenValue);
    return false;
  }

  /// Returns the user's email from shared preferences.
  static String? getEmail() => _preferences.getString(_emailController);

  /// Returns the user's password from shared preferences.
  static int? displayPassword() => _preferences.getInt(_passwordController);

  /// Returns the user's access_token from shared preferences.
  static String? getAccess_Token() => _preferences.getString(_access_token);

  /// Returns the user's refresh_token from shared preferences.
  static String? getRefresh_Token() => _preferences.getString(_refresh_token);

  /// Prints a message indicating that shared preferences have been initialized.
  static initCheck() {
    print('Shared preferences initialized');
  }
}
