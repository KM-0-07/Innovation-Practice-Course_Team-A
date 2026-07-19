import 'meal_plan.dart';

/// Produces a one-week meal plan from user conditions.
///
/// Abstract so the AI backend (or a cached/local source) can be swapped
/// without touching presentation code.
abstract interface class MealPlanRepository {
  /// Throws an `AppException` subtype on failure.
  Future<MealPlan> createWeeklyPlan(MealPlanRequest request);
}
