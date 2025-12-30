import 'package:dio/dio.dart';
import '../storage/token_storage.dart';
import '../../features/auth/services/auth_service.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await TokenStorage.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized - try to refresh token
    if (err.response?.statusCode == 401) {
      // Don't try to refresh if we're already on auth endpoints
      final path = err.requestOptions.path;
      if (path.contains('/auth/mobile/refresh') || 
          path.contains('/auth/mobile/google') ||
          path.contains('/auth/mobile/logout')) {
        handler.next(err);
        return;
      }

      // Try to refresh token
      final refreshed = await AuthService.refreshToken();
      
      if (refreshed) {
        // Retry original request with new token
        try {
          final token = await TokenStorage.getAccessToken();
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $token';
          
          // Create a new Dio instance to retry (avoid interceptor loop)
          final dio = Dio();
          final response = await dio.fetch(options);
          handler.resolve(response);
          return;
        } catch (e) {
          // Retry failed, pass original error
          handler.next(err);
          return;
        }
      }
    }
    
    handler.next(err);
  }
}
