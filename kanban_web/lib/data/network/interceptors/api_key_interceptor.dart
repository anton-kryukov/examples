import 'package:dio/dio.dart';

class BearerTokenInterceptor extends Interceptor {
  BearerTokenInterceptor({required this.bearerToken});

  final String bearerToken;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = 'Bearer $bearerToken';
    super.onRequest(options, handler);
  }
}
