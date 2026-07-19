import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      // Image generation responses can take a while.
      receiveTimeout: const Duration(seconds: 120),
    ),
  );
  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(
        // Never log headers/bodies: requests carry the API key and prompts.
        request: false,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: false,
      ),
    );
  }
  return dio;
}
