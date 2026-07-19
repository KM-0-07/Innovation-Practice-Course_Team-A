import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../core/env/env.dart';
import '../../core/error/app_exception.dart';
import 'ai_image_service.dart';
import 'ai_text_service.dart';

/// Direct REST implementation of the Gemini API (Google AI Studio key).
///
/// Models are resolved from [Env] (text: gemini-3.5-flash, image:
/// gemini-3.1-flash-image "Nano Banana 2") and can be overridden via `.env`
/// without code changes.
///
/// NOTE: this ships the API key inside the client, which is acceptable during
/// development only. The planned production path is Firebase AI Logic
/// (`firebase_ai`) — see TECH_STACK.md. Swap happens in `ai_providers.dart`.
class GeminiRestService implements AiTextService, AiImageService {
  GeminiRestService(this._dio);

  final Dio _dio;

  static const _baseUrl = 'https://generativelanguage.googleapis.com/v1beta';

  @override
  Future<String> generateText({
    required String systemInstruction,
    required String prompt,
  }) async {
    final data = await _generateContent(
      model: Env.geminiTextModel,
      body: {
        'system_instruction': {
          'parts': [
            {'text': systemInstruction},
          ],
        },
        'contents': [
          {
            'parts': [
              {'text': prompt},
            ],
          },
        ],
      },
    );
    final texts = _parts(data)
        .map((part) => part['text'])
        .whereType<String>()
        .toList();
    if (texts.isEmpty) {
      throw const ParseException(cause: 'response contains no text part');
    }
    return texts.join();
  }

  @override
  Future<Uint8List> generateImage({required String prompt}) async {
    final data = await _generateContent(
      model: Env.geminiImageModel,
      body: {
        'contents': [
          {
            'parts': [
              {'text': prompt},
            ],
          },
        ],
        'generationConfig': {
          'responseModalities': ['TEXT', 'IMAGE'],
        },
      },
    );
    for (final part in _parts(data)) {
      // REST responses use camelCase; accept snake_case defensively too.
      final inline = part['inlineData'] ?? part['inline_data'];
      if (inline is Map<String, dynamic> && inline['data'] is String) {
        try {
          return base64Decode(inline['data'] as String);
        } on FormatException catch (e) {
          throw ParseException(cause: e);
        }
      }
    }
    throw const ParseException(cause: 'response contains no image part');
  }

  Future<Map<String, dynamic>> _generateContent({
    required String model,
    required Map<String, Object?> body,
  }) async {
    final apiKey = Env.geminiApiKey;
    if (apiKey == null) {
      throw const MissingApiKeyException();
    }
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_baseUrl/models/$model:generateContent',
        data: body,
        options: Options(headers: {'x-goog-api-key': apiKey}),
      );
      final data = response.data;
      if (data == null) {
        throw const ParseException(cause: 'empty response body');
      }
      return data;
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError =>
          NetworkException(cause: e),
        DioExceptionType.badResponse => ApiException(
            statusCode: e.response?.statusCode,
            detail: _apiErrorDetail(e.response),
            cause: e,
          ),
        _ => UnknownException(cause: e),
      };
    }
  }

  /// Extracts the candidate parts list from a generateContent response.
  List<Map<String, dynamic>> _parts(Map<String, dynamic> data) {
    try {
      final candidates = data['candidates'] as List<dynamic>? ?? const [];
      if (candidates.isEmpty) return const [];
      final content =
          (candidates.first as Map<String, dynamic>)['content']
              as Map<String, dynamic>?;
      final parts = content?['parts'] as List<dynamic>? ?? const [];
      return parts.cast<Map<String, dynamic>>();
    } on TypeError catch (e) {
      throw ParseException(cause: e);
    }
  }

  String? _apiErrorDetail(Response<dynamic>? response) {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final error = data['error'];
      if (error is Map<String, dynamic>) {
        final status = error['status'];
        if (status == 'RESOURCE_EXHAUSTED') {
          return 'Gemini APIの利用上限に達しました。時間をおいて再度お試しください。';
        }
        if (error['message'] is String) {
          return 'Gemini APIエラー: ${error['message']}';
        }
      }
    }
    return null;
  }
}
