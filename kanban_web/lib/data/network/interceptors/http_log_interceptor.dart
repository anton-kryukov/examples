import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class HttpLogInterceptor extends Interceptor {
  final logger = Logger();
  final List<String> sensitiveKeys;

  HttpLogInterceptor({
    this.sensitiveKeys = const [
      'authorization',
      'token',
      'password',
      'secret',
      'code',
    ],
  });

  String _maskValue(dynamic value) => value == null ? 'null' : '***';

  Map<String, dynamic> _maskMap(Map<String, dynamic>? data) {
    if (data == null) return {};
    return data.map((key, value) {
      final masked = sensitiveKeys.any(
        (sensitive) => key.toLowerCase().contains(sensitive),
      );
      return MapEntry(key, masked ? _maskValue(value) : value);
    });
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final maskedHeaders = _maskMap(Map<String, dynamic>.from(options.headers));
    final maskedQueryParams = _maskMap(options.queryParameters);
    final maskedData = options.data is Map<String, dynamic>
        ? _maskMap(options.data as Map<String, dynamic>)
        : options.data;

    logger.d('''
            --- Request ---
            URI: ${options.uri}
            Method: ${options.method}
            Headers: $maskedHeaders
            Query Parameters: $maskedQueryParams
            Data: ${maskedData is Map<String, dynamic> ? jsonEncode(maskedData) : maskedData}
            ''');

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d('''
          --- Response ---
          URI: ${response.requestOptions.uri}
          Status Code: ${response.statusCode}
          Data: ${response.data is Map<String, dynamic> ? jsonEncode(response.data) : response.data}
          ''');

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    logger.e('''
          --- Error ---
          URI: ${err.requestOptions.uri}
          Message: ${err.message}
          Message: ${err.message}
          Data: ${response?.data is Map<String, dynamic> ? jsonEncode(response!.data) : response?.data}
          ''', stackTrace: err.stackTrace);

    super.onError(err, handler);
  }
}
