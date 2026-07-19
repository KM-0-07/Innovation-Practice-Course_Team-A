// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gemini_recipe_image_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recipeImageRepository)
final recipeImageRepositoryProvider = RecipeImageRepositoryProvider._();

final class RecipeImageRepositoryProvider
    extends
        $FunctionalProvider<
          RecipeImageRepository,
          RecipeImageRepository,
          RecipeImageRepository
        >
    with $Provider<RecipeImageRepository> {
  RecipeImageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipeImageRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipeImageRepositoryHash();

  @$internal
  @override
  $ProviderElement<RecipeImageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecipeImageRepository create(Ref ref) {
    return recipeImageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecipeImageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecipeImageRepository>(value),
    );
  }
}

String _$recipeImageRepositoryHash() =>
    r'2d1237aa898a8636e115d3a8bf5f2e9ab29945c1';
