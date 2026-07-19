// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_planner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel: holds the latest generated plan (null until first request)
/// as an [AsyncValue] so the UI renders loading/error/data uniformly.

@ProviderFor(MealPlannerViewModel)
final mealPlannerViewModelProvider = MealPlannerViewModelProvider._();

/// ViewModel: holds the latest generated plan (null until first request)
/// as an [AsyncValue] so the UI renders loading/error/data uniformly.
final class MealPlannerViewModelProvider
    extends $NotifierProvider<MealPlannerViewModel, AsyncValue<MealPlan?>> {
  /// ViewModel: holds the latest generated plan (null until first request)
  /// as an [AsyncValue] so the UI renders loading/error/data uniformly.
  MealPlannerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealPlannerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealPlannerViewModelHash();

  @$internal
  @override
  MealPlannerViewModel create() => MealPlannerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<MealPlan?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<MealPlan?>>(value),
    );
  }
}

String _$mealPlannerViewModelHash() =>
    r'420a2127ec482444608f3809707d98fa344189d3';

/// ViewModel: holds the latest generated plan (null until first request)
/// as an [AsyncValue] so the UI renders loading/error/data uniformly.

abstract class _$MealPlannerViewModel extends $Notifier<AsyncValue<MealPlan?>> {
  AsyncValue<MealPlan?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MealPlan?>, AsyncValue<MealPlan?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MealPlan?>, AsyncValue<MealPlan?>>,
              AsyncValue<MealPlan?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
