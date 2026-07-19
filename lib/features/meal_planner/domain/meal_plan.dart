import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_plan.freezed.dart';

/// Cuisine preference for the weekly plan.
enum CuisineStyle {
  japanese('和食'),
  western('洋食'),
  chinese('中華'),
  any('おまかせ');

  const CuisineStyle(this.label);
  final String label;
}

/// Rough budget per day for the whole household.
enum BudgetLevel {
  low('節約(〜1,000円/日)'),
  medium('標準(〜2,000円/日)'),
  high('こだわり(2,000円〜/日)');

  const BudgetLevel(this.label);
  final String label;
}

/// Conditions the user picks before asking for a weekly plan.
@freezed
abstract class MealPlanRequest with _$MealPlanRequest {
  const factory MealPlanRequest({
    @Default(CuisineStyle.any) CuisineStyle cuisine,
    @Default(BudgetLevel.medium) BudgetLevel budget,
    /// Prefer new / less-common dishes over standards.
    @Default(false) bool preferNewDishes,
    /// Free-form extra request, e.g. allergies.
    @Default('') String extraRequest,
  }) = _MealPlanRequest;
}

/// A generated weekly plan. Kept as markdown for now; a structured
/// per-day model is planned once the prompt format stabilizes.
@freezed
abstract class MealPlan with _$MealPlan {
  const factory MealPlan({
    required String markdown,
    required DateTime createdAt,
  }) = _MealPlan;
}
