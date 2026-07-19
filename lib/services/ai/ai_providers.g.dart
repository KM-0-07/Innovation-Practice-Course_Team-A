// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ★ Implementation swap point.
///
/// Every feature resolves its AI dependency through these providers. To
/// migrate from direct REST to Firebase AI Logic (`firebase_ai`), implement
/// `AiTextService`/`AiImageService` with the new SDK and return it here —
/// no feature or UI code changes.

@ProviderFor(_geminiRestService)
final _geminiRestServiceProvider = _GeminiRestServiceProvider._();

/// ★ Implementation swap point.
///
/// Every feature resolves its AI dependency through these providers. To
/// migrate from direct REST to Firebase AI Logic (`firebase_ai`), implement
/// `AiTextService`/`AiImageService` with the new SDK and return it here —
/// no feature or UI code changes.

final class _GeminiRestServiceProvider
    extends
        $FunctionalProvider<
          GeminiRestService,
          GeminiRestService,
          GeminiRestService
        >
    with $Provider<GeminiRestService> {
  /// ★ Implementation swap point.
  ///
  /// Every feature resolves its AI dependency through these providers. To
  /// migrate from direct REST to Firebase AI Logic (`firebase_ai`), implement
  /// `AiTextService`/`AiImageService` with the new SDK and return it here —
  /// no feature or UI code changes.
  _GeminiRestServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_geminiRestServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_geminiRestServiceHash();

  @$internal
  @override
  $ProviderElement<GeminiRestService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeminiRestService create(Ref ref) {
    return _geminiRestService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeminiRestService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeminiRestService>(value),
    );
  }
}

String _$_geminiRestServiceHash() =>
    r'fbb82640a3da6969989495dfb7360fda7f1b6e92';

@ProviderFor(aiTextService)
final aiTextServiceProvider = AiTextServiceProvider._();

final class AiTextServiceProvider
    extends $FunctionalProvider<AiTextService, AiTextService, AiTextService>
    with $Provider<AiTextService> {
  AiTextServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiTextServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiTextServiceHash();

  @$internal
  @override
  $ProviderElement<AiTextService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AiTextService create(Ref ref) {
    return aiTextService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiTextService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiTextService>(value),
    );
  }
}

String _$aiTextServiceHash() => r'54e3ec1046f6efa5125dccff561f7030051d3224';

@ProviderFor(aiImageService)
final aiImageServiceProvider = AiImageServiceProvider._();

final class AiImageServiceProvider
    extends $FunctionalProvider<AiImageService, AiImageService, AiImageService>
    with $Provider<AiImageService> {
  AiImageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiImageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiImageServiceHash();

  @$internal
  @override
  $ProviderElement<AiImageService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AiImageService create(Ref ref) {
    return aiImageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiImageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiImageService>(value),
    );
  }
}

String _$aiImageServiceHash() => r'09cf185c802ac7c8e10315f4feeaaf4d34421237';
