/// App-wide exception hierarchy.
///
/// Repositories and services throw these instead of raw platform errors so
/// the UI can show a meaningful, user-facing message ([message]) while the
/// original error is preserved in [cause] for logging.
sealed class AppException implements Exception {
  const AppException(this.message, {this.cause});

  /// User-facing message (Japanese).
  final String message;

  /// The underlying error, if any.
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message${cause == null ? '' : ' ($cause)'}';
}

/// Network unreachable / timed out.
class NetworkException extends AppException {
  const NetworkException({super.cause})
      : super('ネットワークに接続できませんでした。通信環境を確認して再度お試しください。');
}

/// The API returned an error response.
class ApiException extends AppException {
  const ApiException({this.statusCode, String? detail, super.cause})
      : super(detail ?? 'サーバーでエラーが発生しました。時間をおいて再度お試しください。');

  final int? statusCode;
}

/// GEMINI_API_KEY is not configured.
class MissingApiKeyException extends AppException {
  const MissingApiKeyException()
      : super('Gemini APIキーが未設定です。.env に GEMINI_API_KEY を設定してください。');
}

/// The API responded but the payload could not be interpreted.
class ParseException extends AppException {
  const ParseException({super.cause})
      : super('応答データの解析に失敗しました。再度お試しください。');
}

/// Anything else.
class UnknownException extends AppException {
  const UnknownException({super.cause})
      : super('予期しないエラーが発生しました。');
}
