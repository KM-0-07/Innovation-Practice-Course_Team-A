import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'ai_image_service.dart';
import 'ai_text_service.dart';
import 'gemini_rest_service.dart';

part 'ai_providers.g.dart';

/// ★ Implementation swap point.
///
/// Every feature resolves its AI dependency through these providers. To
/// migrate from direct REST to Firebase AI Logic (`firebase_ai`), implement
/// `AiTextService`/`AiImageService` with the new SDK and return it here —
/// no feature or UI code changes.
@Riverpod(keepAlive: true)
GeminiRestService _geminiRestService(Ref ref) =>
    GeminiRestService(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
AiTextService aiTextService(Ref ref) => ref.watch(_geminiRestServiceProvider);

@Riverpod(keepAlive: true)
AiImageService aiImageService(Ref ref) => ref.watch(_geminiRestServiceProvider);
