/// Text-generation abstraction.
///
/// UI and repositories depend only on this interface, so the backing
/// implementation (Gemini REST today, Firebase AI Logic later) can be swapped
/// in `ai_providers.dart` without touching any feature code.
abstract interface class AiTextService {
  /// Generates text for [prompt] under the given [systemInstruction].
  ///
  /// Throws an `AppException` subtype on failure.
  Future<String> generateText({
    required String systemInstruction,
    required String prompt,
  });
}
