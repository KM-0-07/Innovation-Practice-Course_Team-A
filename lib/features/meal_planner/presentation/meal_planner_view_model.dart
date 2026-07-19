import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/gemini_meal_plan_repository.dart';
import '../domain/meal_plan.dart';

part 'meal_planner_view_model.g.dart';

/// ViewModel: holds the latest generated plan (null until first request)
/// as an [AsyncValue] so the UI renders loading/error/data uniformly.
@riverpod
class MealPlannerViewModel extends _$MealPlannerViewModel {
  @override
  AsyncValue<MealPlan?> build() => const AsyncData(null);

  Future<void> generate(MealPlanRequest request) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(mealPlanRepositoryProvider).createWeeklyPlan(request),
    );
  }
}
