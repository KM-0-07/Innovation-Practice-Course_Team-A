import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../services/ai/ai_image_service.dart';
import '../../../services/ai/ai_providers.dart';
import '../domain/recipe_image_repository.dart';

part 'gemini_recipe_image_repository.g.dart';

class GeminiRecipeImageRepository implements RecipeImageRepository {
  GeminiRecipeImageRepository(this._imageService);

  final AiImageService _imageService;

  @override
  Future<Uint8List> generateFromRecipe(String recipeText) {
    final prompt = '''
以下のレシピの完成した料理の写真を1枚生成してください。

## 撮影条件
- 家庭のダイニングテーブルに置かれた、盛り付け済みの完成品
- 自然光、暖かみのある色調、やや斜め上からのアングル
- 食欲をそそる、実際に作れる現実的な見た目(過度な演出はしない)

## レシピ
$recipeText
''';
    return _imageService.generateImage(prompt: prompt);
  }
}

@riverpod
RecipeImageRepository recipeImageRepository(Ref ref) =>
    GeminiRecipeImageRepository(ref.watch(aiImageServiceProvider));
