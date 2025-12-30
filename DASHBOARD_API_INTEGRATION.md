# BioDocsAI Dashboard API Integration

## Overview

The dashboard screen is now fully integrated with your backend API at `https://www.biodocs.ai/api/dashboard/summary`. The mobile app functions as a thin client that:

- **Fetches** real backend data (no mock data)
- **Parses** the response into strongly-typed Dart models
- **Renders** features dynamically based on backend configuration
- **Handles** HTTP status codes (200/401/500)
- **Routes** to feature screens via backend-provided keys

## Architecture

### Models (`lib/features/dashboard/models/`)

**DashboardResponse** - Main container for dashboard data
- Automatically sorts features by `order` field
- Filters to only enabled features
- Parses JSON from `/api/dashboard/summary` endpoint

**UserInfo** - User profile data
- `id`, `name`, `email`, `avatar` (optional)
- `subscriptionPlan` (defaults to "free")
- `credits` (defaults to 0)

**DashboardFeature** - Individual feature configuration
- `key` - Unique identifier used for routing (research, documents, chat, meetings, profile, etc.)
- `label` - Display name
- `description` - Feature description
- `icon` - Icon name (research, documents, meetings, chat, profile, etc.)
- `order` - Display order (auto-sorted)
- `enabled` - Visibility flag
- `badge` - Optional: "NEW", "HOT", "POPULAR"

**DashboardStats** - Usage statistics
- `totalDocuments`, `totalChats`, `totalMeetings` - Activity counts
- `lastActive` - Last activity timestamp

### Service (`lib/features/dashboard/services/dashboard_service.dart`)

**DashboardService.fetchDashboard()** - Main API call method

```dart
final response = await DashboardService.fetchDashboard();
// Returns: DashboardResponse
// Throws: UnauthorizedException (401), ServerException (500), NetworkException
```

**Error Handling:**
- **401 Unauthorized**: Automatically logs out user and throws `UnauthorizedException`
- **500 Server Error**: Throws `ServerException` for error state UI
- **Network Errors**: Throws `NetworkException` for connectivity issues

### Screen (`lib/features/dashboard/screens/dashboard_screen.dart`)

**DashboardScreen** - Main dashboard UI

**Features:**
- Loading state (centered spinner)
- Welcome header with user avatar, name, subscription plan, credits
- Stats cards showing activity counts
- Feature grid (2 columns) with dynamic sorting by backend order
- Feature filtering (only enabled features shown)
- Error state with "Try Again" button
- Empty state for no features

**Feature Card Widget** (`lib/features/dashboard/widgets/feature_card.dart`)**
- Displays: Icon, Label, Description, Optional Badge
- Icon mapping from string to Flutter IconData
- Badge colors: GREEN (NEW), RED (HOT), BLUE (POPULAR)
- Tap handler routes to feature-specific screens

### Navigation

Routes are defined in `lib/app.dart`:
```dart
routes: {
  '/': (context) => const SplashScreen(),
  '/login': (context) => const LoginScreen(),
  '/dashboard': (context) => const DashboardScreen(),
}
```

Feature navigation in `DashboardScreen._handleFeatureTap()`:
```dart
switch (feature.key.toLowerCase()) {
  case 'research':
    _navigateToFeature('Research');
  case 'documents':
  case 'files':
    _navigateToFeature('Documents');
  case 'chat':
    _navigateToFeature('Chat');
  case 'meetings':
  case 'video':
    _navigateToFeature('Meetings');
  case 'profile':
    _navigateToFeature('Profile');
}
```

## API Integration

### Request

```
GET /api/dashboard/summary
Authorization: Bearer <jwt_token>
```

Bearer token is automatically injected by `AuthInterceptor` in `DioClient`.

### Expected Response (200 OK)

```json
{
  "user": {
    "id": "user123",
    "name": "John Doe",
    "email": "john@example.com",
    "avatar": "https://...",
    "subscriptionPlan": "premium",
    "credits": 150
  },
  "features": [
    {
      "key": "research",
      "label": "Research",
      "description": "Search and analyze documents",
      "icon": "search",
      "order": 1,
      "enabled": true,
      "badge": "HOT"
    },
    {
      "key": "documents",
      "label": "My Documents",
      "description": "Manage uploaded files",
      "icon": "documents",
      "order": 2,
      "enabled": true
    },
    {
      "key": "chat",
      "label": "Chat",
      "description": "Chat with AI assistant",
      "icon": "chat",
      "order": 3,
      "enabled": true,
      "badge": "NEW"
    },
    {
      "key": "meetings",
      "label": "Meetings",
      "description": "Video meetings and recordings",
      "icon": "meetings",
      "order": 4,
      "enabled": true
    },
    {
      "key": "profile",
      "label": "Profile",
      "description": "Account settings",
      "icon": "profile",
      "order": 5,
      "enabled": true
    }
  ],
  "stats": {
    "totalDocuments": 42,
    "totalChats": 15,
    "totalMeetings": 3,
    "lastActive": "2025-01-15T10:30:00Z"
  }
}
```

### Error Responses

**401 Unauthorized**
- User session expired
- Action: Automatic logout, redirect to login screen
- Triggered when: Token invalid or expired

**500 Server Error**
- Backend service error
- Action: Show error message with retry button
- Triggered when: Server-side issue

**Network Error**
- Connection timeout or no internet
- Action: Show network error message with retry button
- Triggered when: Client cannot reach server

## Data Flow

1. **SplashScreen** checks if user is logged in
2. **If logged in**: Navigates to DashboardScreen
3. **DashboardScreen.initState()**: Calls `DashboardService.fetchDashboard()`
4. **While loading**: Shows CircularProgressIndicator
5. **On success**: Renders welcome header + stats + feature grid
6. **On error**: Shows error state with retry button
7. **On feature tap**: Routes to feature-specific screen

## UI States

### Loading
- Centered spinner indicating data is being fetched

### Success
- Welcome section with user info
- Stats cards (documents, chats, meetings count)
- Feature grid sorted by backend-provided order
- Each feature card has icon, label, description, optional badge

### Error
- Icon + error message
- "Try Again" button to retry API call
- 401 errors trigger automatic redirect to login

### Empty
- Message when no features are available

## Feature Icon Mapping

The app automatically maps icon strings to Flutter IconData:

| String | Icon |
|--------|------|
| research, search | Icons.search |
| documents, files, document, file | Icons.description |
| chat, messages, message | Icons.chat |
| meetings, meeting, video | Icons.videocam |
| profile, user, account | Icons.person |
| settings | Icons.settings |
| analysis | Icons.analytics |
| report | Icons.assessment |
| share | Icons.share |
| download | Icons.download |
| *default* | Icons.dashboard |

## Implementation Notes

### No Mock Data
- Dashboard only shows backend-controlled features
- No hardcoded feature lists
- Order and visibility controlled by backend `features` array

### Automatic Token Management
- `DioClient` automatically attaches JWT to all requests
- Token stored securely in `flutter_secure_storage`
- No manual token handling in business logic

### Backward Compatible
- Login still works with mock tokens
- Can easily switch to real Google Sign-In via `AuthService.loginWithGoogle()`
- Existing auth architecture unchanged

### State Management Ready
- Current implementation uses StatefulWidget + FutureBuilder
- Can be upgraded to flutter_riverpod (already in pubspec)
- Service layer ready for StateNotifier/AsyncValue conversion

## Testing the Dashboard

### With Mock Login
1. App launches to SplashScreen
2. Auto-navigates to LoginScreen (no token)
3. Tap "Sign in" button (uses mock token)
4. Navigates to DashboardScreen
5. Fetches data from backend
6. Displays features from response

### Error Scenarios

**Test 401 Error:**
- Manually expire token in `flutter_secure_storage`
- App will logout and redirect to LoginScreen

**Test 500 Error:**
- Backend returns 500
- Dashboard shows error + retry button

**Test Network Error:**
- Disable internet
- Dashboard shows network error + retry button

### Feature Routing

Tap any feature card to navigate to that feature's screen. The switch/case in `_handleFeatureTap()` routes to the appropriate feature implementation.

## Future Enhancements

1. **Add feature-specific screens** - Implement Research, Documents, Chat, Meetings, Profile screens
2. **Add refresh gesture** - Pull-to-refresh dashboard data
3. **Add pagination** - If features list becomes large
4. **Add search** - Filter features by label
5. **Add favorites** - Pin frequently used features
6. **Add offline support** - Cache dashboard data
7. **Add animations** - Fade/slide transitions for features
8. **Add real Google Sign-In** - Currently using mock tokens

## Files Modified/Created

### New Files
- `lib/features/dashboard/models/dashboard_models.dart` - All dashboard models
- `lib/features/dashboard/services/dashboard_service.dart` - API service
- `lib/features/dashboard/widgets/feature_card.dart` - Feature card UI component
- `lib/features/dashboard/screens/dashboard_screen.dart` - Main dashboard screen

### Modified Files
- `lib/app.dart` - Added named routes
- `lib/core/config/api_endpoints.dart` - Added dashboard endpoint
- `lib/features/splash/splash_screen.dart` - Updated to use named routes

### Unchanged (Still Working)
- `lib/core/storage/token_storage.dart` - Token persistence
- `lib/core/network/dio_client.dart` - HTTP client
- `lib/core/network/auth_interceptor.dart` - Auth header injection
- `lib/features/auth/services/auth_service.dart` - Authentication
- `lib/features/auth/controllers/auth_controller.dart` - Auth API
- `lib/features/auth/screens/login_screen.dart` - Login UI

## Troubleshooting

### Dashboard shows loading forever
- Check backend API is running and accessible
- Verify API endpoint in `lib/core/config/env.dart`
- Check network connectivity

### 401 error on dashboard
- Token might be expired
- Verify token is being saved correctly in `TokenStorage`
- Check auth interceptor is attaching token correctly

### Icons not showing
- Feature icon string doesn't match any in the icon map
- Add new icon mapping to `FeatureCard._getIconFromString()`

### Features not appearing
- Check backend returned `"enabled": true` for each feature
- Verify `features` array is not empty in response
- Check console for parsing errors

---

**API Base URL**: `https://www.biodocs.ai/api`
**Endpoint**: `/dashboard/summary`
**Auth**: Bearer token (JWT)
**Built with**: Flutter 3.32.6, Dart 3.6.1
