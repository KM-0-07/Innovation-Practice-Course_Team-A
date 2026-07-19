import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/gemini_recipe_image_repository.dart';

part 'recipe_image_view_model.g.dart';

/// ViewModel: holds the latest generated image bytes (null until first run).
@riverpod
class RecipeImageViewModel extends _$RecipeImageViewModel {
  @override
  AsyncValue<Uint8List?> build() => const AsyncData(null);

  Future<void> generate(String recipeText) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(recipeImageRepositoryProvider).generateFromRecipe(recipeText),
    );
  }
}
