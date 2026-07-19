import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Loads `.env` defensively: a missing file must never crash the app —
/// features that need keys degrade gracefully instead.
Future<void> loadEnv() async {
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('.env not found — API-key features are disabled. ($e)');
  }
}

/// Typed, null-safe access to environment values.
abstract final class Env {
  /// Returns the Gemini API key, or `null` when unset / left as the
  /// `.env.example` placeholder.
  static String? get geminiApiKey {
    try {
      final value = dotenv.maybeGet('GEMINI_API_KEY');
      if (value == null || value.isEmpty || value == 'your_key_here') {
        return null;
      }
      return value;
    } catch (_) {
      // dotenv not initialized (e.g. in widget tests).
      return null;
    }
  }

  static bool get hasGeminiApiKey => geminiApiKey != null;

  /// Text model (free tier available). Override with GEMINI_TEXT_MODEL.
  static String get geminiTextModel =>
      _maybe('GEMINI_TEXT_MODEL') ?? 'gemini-3.5-flash';

  /// Image model "Nano Banana 2" (paid tier only as of 2026-07 — see
  /// TECH_STACK.md). Override with GEMINI_IMAGE_MODEL.
  static String get geminiImageModel =>
      _maybe('GEMINI_IMAGE_MODEL') ?? 'gemini-3.1-flash-image';

  static String? _maybe(String key) {
    try {
      final value = dotenv.maybeGet(key);
      return (value == null || value.isEmpty) ? null : value;
    } catch (_) {
      return null;
    }
  }
}
