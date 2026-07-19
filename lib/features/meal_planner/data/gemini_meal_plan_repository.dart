import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../services/ai/ai_providers.dart';
import '../../../services/ai/ai_text_service.dart';
import '../domain/meal_plan.dart';
import '../domain/meal_plan_repository.dart';

part 'gemini_meal_plan_repository.g.dart';

class GeminiMealPlanRepository implements MealPlanRepository {
  GeminiMealPlanRepository(this._textService);

  final AiTextService _textService;

  @override
  Future<MealPlan> createWeeklyPlan(MealPlanRequest request) async {
    final markdown = await _textService.generateText(
      systemInstruction: _buildSystemInstruction(request),
      prompt: '今週1週間分(7日分)の夕食の献立を提案してください。',
    );
    return MealPlan(markdown: markdown, createdAt: DateTime.now());
  }

  String _buildSystemInstruction(MealPlanRequest request) {
    final buffer = StringBuffer()
      ..writeln('あなたは家庭料理の献立を提案するプロの料理アドバイザーです。')
      ..writeln('以下の条件を必ず守って、月曜から日曜までの7日分の夕食献立を日本語で提案してください。')
      ..writeln()
      ..writeln('## 条件')
      ..writeln('- 料理ジャンル: ${request.cuisine.label}')
      ..writeln('- 予算: ${request.budget.label}')
      ..writeln(
        request.preferNewDishes
            ? '- 定番料理より、目新しい料理・新作レシピを優先すること'
            : '- 作りやすい定番料理を中心にすること',
      );
    if (request.extraRequest.trim().isNotEmpty) {
      buffer.writeln('- その他の要望: ${request.extraRequest.trim()}');
    }
    buffer
      ..writeln()
      ..writeln('## 出力形式')
      ..writeln('- Markdownで、曜日ごとに「## 月曜日」のような見出しを付けること')
      ..writeln('- 各日: 主菜・副菜・汁物、概算費用、簡単な作り方(3ステップ以内)を含めること')
      ..writeln('- 最後に1週間分のまとめ買いリストを「## 買い物リスト」として付けること');
    return buffer.toString();
  }
}

@riverpod
MealPlanRepository mealPlanRepository(Ref ref) =>
    GeminiMealPlanRepository(ref.watch(aiTextServiceProvider));
