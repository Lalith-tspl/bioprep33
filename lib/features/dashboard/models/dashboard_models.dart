class UserInfo {
  final String id;
  final String name;
  final String email;
  final String? image;
  final String role;
  final bool hasAccess;
  final String subscriptionPlan;
  final String? subscriptionEnd;
  final int credits;

  UserInfo({
    required this.id,
    required this.name,
    required this.email,
    this.image,
    required this.role,
    required this.hasAccess,
    required this.subscriptionPlan,
    this.subscriptionEnd,
    required this.credits,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'User',
      email: json['email'] as String? ?? '',
      image: json['image'] as String?,
      role: json['role'] as String? ?? 'USER',
      hasAccess: json['hasAccess'] as bool? ?? false,
      subscriptionPlan: json['subscriptionPlan'] as String? ?? 'free',
      subscriptionEnd: json['subscriptionEnd'] as String?,
      credits: json['credits'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'image': image,
      'role': role,
      'hasAccess': hasAccess,
      'subscriptionPlan': subscriptionPlan,
      'subscriptionEnd': subscriptionEnd,
      'credits': credits,
    };
  }
}

class DashboardFeature {
  final String key;
  final String label;
  final String description;
  final String icon;
  final String? color;
  final int order;
  final bool enabled;
  final String? badge;

  DashboardFeature({
    required this.key,
    required this.label,
    required this.description,
    required this.icon,
    this.color,
    required this.order,
    required this.enabled,
    this.badge,
  });

  factory DashboardFeature.fromJson(Map<String, dynamic> json) {
    return DashboardFeature(
      key: json['key'] as String,
      label: json['label'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String?,
      order: json['order'] as int? ?? 999,
      enabled: json['enabled'] as bool? ?? true,
      badge: json['badge'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'label': label,
      'description': description,
      'icon': icon,
      'color': color,
      'order': order,
      'enabled': enabled,
      'badge': badge,
    };
  }
}

class DashboardStats {
  final int totalCreditsUsed;
  final int totalDocumentsCreated;
  final int totalGroupMembers;

  DashboardStats({
    required this.totalCreditsUsed,
    required this.totalDocumentsCreated,
    required this.totalGroupMembers,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalCreditsUsed: json['totalCreditsUsed'] as int? ?? 0,
      totalDocumentsCreated: json['totalDocumentsCreated'] as int? ?? 0,
      totalGroupMembers: json['totalGroupMembers'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCreditsUsed': totalCreditsUsed,
      'totalDocumentsCreated': totalDocumentsCreated,
      'totalGroupMembers': totalGroupMembers,
    };
  }
}

class DashboardResponse {
  final bool success;
  final UserInfo user;
  final List<DashboardFeature> features;
  final DashboardStats stats;

  DashboardResponse({
    required this.success,
    required this.user,
    required this.features,
    required this.stats,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    final featuresList = (json['features'] as List<dynamic>?)
        ?.map((f) => DashboardFeature.fromJson(f as Map<String, dynamic>))
        .toList() ??
        [];
    
    // Sort by order field
    featuresList.sort((a, b) => a.order.compareTo(b.order));

    return DashboardResponse(
      success: json['success'] as bool? ?? true,
      user: UserInfo.fromJson(json['user'] as Map<String, dynamic>),
      features: featuresList.where((f) => f.enabled).toList(),
      stats: DashboardStats.fromJson(json['stats'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'features': features.map((f) => f.toJson()).toList(),
      'stats': stats.toJson(),
    };
  }
}
