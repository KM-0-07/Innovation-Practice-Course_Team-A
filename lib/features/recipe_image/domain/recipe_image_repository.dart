import 'dart:typed_data';

/// Turns a recipe text into a finished-dish image.
abstract interface class RecipeImageRepository {
  /// Throws an `AppException` subtype on failure.
  Future<Uint8List> generateFromRecipe(String recipeText);
}
