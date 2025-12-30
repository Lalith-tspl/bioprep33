class ApiEndpoints {
  static const String auth = "/auth";
  static const String mobile = "$auth/mobile";
  
  static const String googleLogin = "$mobile/google";
  static const String refresh = "$mobile/refresh";
  static const String session = "$mobile/session";
  static const String logout = "$mobile/logout";
  
  static const String users = "/users";
  static const String profile = "$users/profile";
  
  static const String dashboard = "/dashboard";
  static const String dashboardSummary = "$dashboard/summary";
  
  static const String research = "/research";
  static const String documents = "/documents";
  static const String meetings = "/meetings";
  static const String chat = "/chat";
}
