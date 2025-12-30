import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_storage.dart';

class AuthService {
  // Google Sign-In instance
  // serverClientId = Web Client ID (for backend verification of idToken)
  // The Android client ID is auto-detected from package name + SHA-1
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    // Web Client ID for your backend to verify the idToken
    serverClientId: '234210942615-5id1khrm7hn18ee175128p5ijtpmtkar.apps.googleusercontent.com',
  );

  /// Get current Google account (if already signed in)
  static Future<GoogleSignInAccount?> getCurrentGoogleAccount() async {
    return _googleSignIn.currentUser;
  }

  /// Sign in with Google (native SDK)
  static Future<GoogleSignInAccount?> signInWithGoogle() async {
    try {
      final account = await _googleSignIn.signIn();
      return account;
    } catch (error) {
      print('❌ Google sign-in error: $error');
      return null;
    }
  }

  /// Exchange Google tokens for app JWT tokens
  static Future<Map<String, dynamic>?> authenticateWithBackend(GoogleSignInAccount account) async {
    try {
      // Get authentication tokens from Google
      final authentication = await account.authentication;
      
      if (authentication.idToken == null) {
        print('❌ No idToken from Google');
        return null;
      }

      // Send to backend for verification and JWT generation
      final response = await DioClient.dio.post(
        ApiEndpoints.googleLogin,
        data: {
          'idToken': authentication.idToken,
          'accessToken': authentication.accessToken,
        },
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        // Store tokens securely
        await TokenStorage.saveTokens(
          accessToken: response.data['accessToken'],
          refreshToken: response.data['refreshToken'],
        );
        
        print('✅ Backend authentication successful');
        return response.data;
      } else {
        print('❌ Backend error: ${response.data}');
        return null;
      }
    } catch (error) {
      print('❌ Backend authentication error: $error');
      return null;
    }
  }

  /// Full login flow: Google Sign-In + Backend Authentication
  static Future<Map<String, dynamic>?> login() async {
    // Step 1: Google Sign-In
    final account = await signInWithGoogle();
    if (account == null) {
      return null;
    }

    // Step 2: Authenticate with backend
    final result = await authenticateWithBackend(account);
    return result;
  }

  /// 🔴 MOCK LOGIN (for testing without backend)
  static Future<bool> mockLogin() async {
    await TokenStorage.saveTokens(
      accessToken: 'mock_access_token',
      refreshToken: 'mock_refresh_token',
    );
    return true;
  }

  /// Check if user has valid session
  static Future<bool> checkSession() async {
    try {
      final token = await TokenStorage.getAccessToken();
      if (token == null || token.isEmpty) {
        return false;
      }
      
      // Verify with backend
      final response = await DioClient.dio.get(ApiEndpoints.session);
      return response.data['authenticated'] == true;
    } catch (_) {
      return false;
    }
  }

  /// Refresh access token using refresh token
  static Future<bool> refreshToken() async {
    try {
      final refreshToken = await TokenStorage.getRefreshToken();
      if (refreshToken == null) {
        return false;
      }

      final response = await DioClient.dio.post(
        ApiEndpoints.refresh,
        options: Options(
          headers: {'Authorization': 'Bearer $refreshToken'},
        ),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        await TokenStorage.saveTokens(
          accessToken: response.data['accessToken'],
          refreshToken: response.data['refreshToken'],
        );
        print('✅ Token refreshed');
        return true;
      }
      return false;
    } catch (error) {
      print('❌ Token refresh failed: $error');
      return false;
    }
  }

  /// Logout - clear Google session and local tokens
  static Future<void> logout() async {
    try {
      // Try to notify backend (ignore errors)
      try {
        await DioClient.dio.post(ApiEndpoints.logout);
      } catch (_) {}
      
      // Sign out from Google
      await _googleSignIn.signOut();
      
      // Clear local tokens
      await TokenStorage.clear();
      
      print('✅ Logged out successfully');
    } catch (error) {
      print('❌ Logout error: $error');
      // Still clear local tokens even if backend fails
      await TokenStorage.clear();
    }
  }

  /// Check if user is currently logged in (has valid token)
  static Future<bool> isLoggedIn() async {
    final token = await TokenStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
