import 'dart:async';

import 'package:dio/dio.dart';

import '../utils/app_constants.dart';

class DioClient {
  DioClient({required String apiKey})
    : _dio = Dio(
        BaseOptions(
          baseUrl: AppConstants.openAiBaseUrl,
          connectTimeout: const Duration(
            milliseconds: AppConstants.connectTimeoutMs,
          ),
          receiveTimeout: const Duration(
            milliseconds: AppConstants.receiveTimeoutMs,
          ),
          sendTimeout: const Duration(milliseconds: AppConstants.sendTimeoutMs),
          headers: {
            'Content-Type': 'application/json',
            if (apiKey.isNotEmpty) 'Authorization': 'Bearer $apiKey',
          },
        ),
      ) {
    _dio.interceptors.add(_RetryInterceptor(_dio));
  }

  final Dio _dio;

  Dio get instance => _dio;
}

class _RetryInterceptor extends Interceptor {
  _RetryInterceptor(this._dio);

  final Dio _dio;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final retries = (request.extra['retries'] as int?) ?? 0;

    final shouldRetry =
        retries < AppConstants.retryCount &&
        (err.type == DioExceptionType.connectionTimeout ||
            err.type == DioExceptionType.receiveTimeout ||
            err.type == DioExceptionType.sendTimeout ||
            err.type == DioExceptionType.connectionError);

    if (!shouldRetry) {
      handler.next(err);
      return;
    }

    request.extra['retries'] = retries + 1;

    try {
      final response = await _dio.fetch<dynamic>(request);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }
}
