import '../services/auth_service.dart';

class AuthController {
  /// Login with Google OAuth (real authentication)
  static Future<bool> loginWithGoogle() async {
    final result = await AuthService.login();
    return result != null;
  }

  /// Mock login for testing without backend
  static Future<bool> mockLogin() async {
    return AuthService.mockLogin();
  }

  /// Check if user is currently logged in
  static Future<bool> isLoggedIn() async {
    return AuthService.isLoggedIn();
  }

  /// Verify session is still valid with backend
  static Future<bool> verifySession() async {
    return AuthService.checkSession();
  }

  /// Refresh access token
  static Future<bool> refreshToken() async {
    return AuthService.refreshToken();
  }

  /// Logout user
  static Future<void> logout() async {
    return AuthService.logout();
  }
}
