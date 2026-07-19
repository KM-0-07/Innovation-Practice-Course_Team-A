// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_image_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel: holds the latest generated image bytes (null until first run).

@ProviderFor(RecipeImageViewModel)
final recipeImageViewModelProvider = RecipeImageViewModelProvider._();

/// ViewModel: holds the latest generated image bytes (null until first run).
final class RecipeImageViewModelProvider
    extends $NotifierProvider<RecipeImageViewModel, AsyncValue<Uint8List?>> {
  /// ViewModel: holds the latest generated image bytes (null until first run).
  RecipeImageViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipeImageViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipeImageViewModelHash();

  @$internal
  @override
  RecipeImageViewModel create() => RecipeImageViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Uint8List?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Uint8List?>>(value),
    );
  }
}

String _$recipeImageViewModelHash() =>
    r'8981927c7883b336d422fe3923d2b2b9f23c5799';

/// ViewModel: holds the latest generated image bytes (null until first run).

abstract class _$RecipeImageViewModel
    extends $Notifier<AsyncValue<Uint8List?>> {
  AsyncValue<Uint8List?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Uint8List?>, AsyncValue<Uint8List?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Uint8List?>, AsyncValue<Uint8List?>>,
              AsyncValue<Uint8List?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
