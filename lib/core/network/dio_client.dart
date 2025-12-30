import 'package:dio/dio.dart';
import '../config/env.dart';
import 'auth_interceptor.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      contentType: 'application/json',
    ),
  )..interceptors.add(AuthInterceptor());
}
