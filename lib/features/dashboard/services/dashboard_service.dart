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
          "key": "study_groups",
          "label": "Study Groups",
          "description": "Create groups to chat, share documents, live stream & collaborate",
          "icon": "groups",
          "order": 1,
          "enabled": true,
          "badge": "NEW",
          "color": "#9C27B0"
        },
        {
          "key": "pdf_analysis",
          "label": "PDF Analysis & Articles",
          "description": "Upload PDFs, get AI analysis, generate research articles & export",
          "icon": "analysis",
          "order": 2,
          "enabled": true,
          "badge": "NEW",
          "color": "#2196F3"
        },
        {
          "key": "video_meetings",
          "label": "Video Meetings",
          "description": "HIPAA-ready video conferencing for CME, grand rounds & telemedicine",
          "icon": "meetings",
          "order": 3,
          "enabled": true,
          "badge": "HOT",
          "color": "#E91E63"
        },
        {
          "key": "file_manager",
          "label": "File Manager",
          "description": "Organize and manage all your research documents securely",
          "icon": "files",
          "order": 4,
          "enabled": true,
          "badge": null,
          "color": "#FF9800"
        },
        {
          "key": "presentations",
          "label": "Create Presentations",
          "description": "Generate professional medical presentations with AI",
          "icon": "presentation",
          "order": 5,
          "enabled": true,
          "badge": null,
          "color": "#00BCD4"
        },
        {
          "key": "research_papers",
          "label": "Research Papers",
          "description": "Write academic papers with citations and references",
          "icon": "documents",
          "order": 6,
          "enabled": true,
          "badge": null,
          "color": "#9C27B0"
        },
        {
          "key": "lab_research",
          "label": "Lab & Research",
          "description": "Access lab protocols, research tools and scientific methods",
          "icon": "science",
          "order": 7,
          "enabled": true,
          "badge": null,
          "color": "#4CAF50"
        },
        {
          "key": "case_studies",
          "label": "Case Studies",
          "description": "Explore real clinical case studies with detailed analysis",
          "icon": "documents",
          "order": 8,
          "enabled": true,
          "badge": "POPULAR",
          "color": "#FF9800"
        },
        {
          "key": "ai_chat",
          "label": "AI Chat Assistant",
          "description": "Start a conversation with our specialized medical AI agents",
          "icon": "chat",
          "order": 9,
          "enabled": true,
          "badge": null,
          "color": "#2196F3"
        },
        {
          "key": "study",
          "label": "Medical Learning Hub",
          "description": "AI-powered study companion for exams. Generate quizzes, flashcards & more",
          "icon": "school",
          "order": 10,
          "enabled": true,
          "badge": "HOT",
          "color": "#9C27B0"
        },
        {
          "key": "research",
          "label": "Research Hub",
          "description": "Deep research and paper analysis with AI",
          "icon": "search",
          "order": 11,
          "enabled": true,
          "badge": null,
          "color": "#4285F4"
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
    // For demo mode or when backend is not available, use mock data
    try {
      final response = await DioClient.dio.get(
        ApiEndpoints.dashboardSummary,
      );

      if (response.statusCode == 200) {
        return DashboardResponse.fromJson(response.data as Map<String, dynamic>);
      } else {
        // Fallback to mock data
        print('⚠️ Backend returned ${response.statusCode}, using mock data');
        return _getMockDashboard();
      }
    } on DioException catch (e) {
      // For any error, fallback to mock data for demo purposes
      print('⚠️ Backend unavailable: ${e.message}');
      print('   Using mock data for demo mode');
      return _getMockDashboard();
    } catch (e) {
      // Fallback to mock data
      print('⚠️ Error: $e, using mock data');
      return _getMockDashboard();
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
