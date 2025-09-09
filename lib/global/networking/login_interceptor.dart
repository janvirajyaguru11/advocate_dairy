import 'package:dio/dio.dart';

import '../utils/logger.dart';

class LoginInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logPrint('Request: ${options.method} ${options.uri}');
    logPrint('Header: ${options.headers}');
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logPrint('Response Code: ${response.statusCode}');
    logPrint('Response Full: ${response.data}');
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logPrint('Error: ${err.message}', name: 'ApiInterceptor');
    return handler.next(err);
  }
}
