import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../models/dashboard_models.dart';

class DashboardService {
  // TODO: Remove this mock data once backend endpoint is ready
  static DashboardResponse _getMockDashboard() {
    return DashboardResponse.fromJson({
      "success": true,
      "user": {
        "id": "user_123",
        "name": "John Doe",
        "email": "john@biodocs.ai",
        "image": null,
        "role": "user",
        "hasAccess": true,
        "credits": 500,
        "subscriptionPlan": "premium",
        "subscriptionEnd": "2025-12-31T23:59:59Z"
      },
      "features": [
        {
          "key": "research",
          "label": "Research",
          "description": "Search and analyze documents",
          "icon": "search",
          "order": 1,
          "enabled": true,
          "badge": "HOT",
          "color": "#4285F4"
        },
        {
          "key": "documents",
          "label": "My Documents",
          "description": "Upload and manage your files",
          "icon": "documents",
          "order": 2,
          "enabled": true,
          "badge": null,
          "color": "#34A853"
        },
        {
          "key": "chat",
          "label": "Chat with AI",
          "description": "Chat with our AI assistant",
          "icon": "chat",
          "order": 3,
          "enabled": true,
          "badge": "NEW",
          "color": "#FBBC05"
        },
        {
          "key": "meetings",
          "label": "Meetings",
          "description": "Schedule and join meetings",
          "icon": "meetings",
          "order": 4,
          "enabled": true,
          "badge": null,
          "color": "#EA4335"
        },
        {
          "key": "profile",
          "label": "Profile",
          "description": "Manage your account settings",
          "icon": "profile",
          "order": 5,
          "enabled": true,
          "badge": null,
          "color": "#9C27B0"
        }
      ],
      "stats": {
        "totalCreditsUsed": 150,
        "totalDocumentsCreated": 42,
        "totalGroupMembers": 5
      }
    });
  }

  static Future<DashboardResponse> fetchDashboard() async {
    try {
      final response = await DioClient.dio.get(
        ApiEndpoints.dashboardSummary,
      );

      if (response.statusCode == 200) {
        return DashboardResponse.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw Exception('Failed to fetch dashboard: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // Handle 404 - Endpoint not implemented yet, use mock data
      if (e.response?.statusCode == 404) {
        print('⚠️ Dashboard endpoint not found (404), using mock data');
        print('   Backend endpoint: ${ApiEndpoints.dashboardSummary}');
        print('   Full URL: ${DioClient.dio.options.baseUrl}${ApiEndpoints.dashboardSummary}');
        return _getMockDashboard();
      }

      // Handle 401 - Unauthorized
      if (e.response?.statusCode == 401) {
        // Token expired or invalid, logout user
        await AuthController.logout();
        throw UnauthorizedException('Session expired. Please login again.');
      }

      // Handle 500 - Server Error
      if (e.response?.statusCode == 500) {
        throw ServerException('Server error occurred. Please try again later.');
      }

      // Handle network errors
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('Connection timeout. Please check your internet connection.');
      }

      if (e.type == DioExceptionType.unknown) {
        throw NetworkException('Network error occurred. Please try again.');
      }

      throw Exception('Failed to fetch dashboard: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}

class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException(this.message);

  @override
  String toString() => message;
}

class ServerException implements Exception {
  final String message;
  ServerException(this.message);

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);

  @override
  String toString() => message;
}
