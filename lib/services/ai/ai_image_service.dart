import 'dart:typed_data';

/// Image-generation abstraction (see `ai_text_service.dart` for the
/// swap-implementation rationale).
abstract interface class AiImageService {
  /// Generates an image for [prompt] and returns its raw bytes (PNG/JPEG).
  ///
  /// Throws an `AppException` subtype on failure.
  Future<Uint8List> generateImage({required String prompt});
}
