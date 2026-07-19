import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env/env.dart';
import '../../../core/widgets/error_snackbar.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../domain/meal_plan.dart';
import 'meal_planner_view_model.dart';

class MealPlannerScreen extends ConsumerStatefulWidget {
  const MealPlannerScreen({super.key});

  @override
  ConsumerState<MealPlannerScreen> createState() => _MealPlannerScreenState();
}

class _MealPlannerScreenState extends ConsumerState<MealPlannerScreen> {
  var _cuisine = CuisineStyle.any;
  var _budget = BudgetLevel.medium;
  var _preferNewDishes = false;
  final _extraRequestController = TextEditingController();

  @override
  void dispose() {
    _extraRequestController.dispose();
    super.dispose();
  }

  void _generate() {
    ref.read(mealPlannerViewModelProvider.notifier).generate(
          MealPlanRequest(
            cuisine: _cuisine,
            budget: _budget,
            preferNewDishes: _preferNewDishes,
            extraRequest: _extraRequestController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final planState = ref.watch(mealPlannerViewModelProvider);
    ref.listenAsyncErrors(context, mealPlannerViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('献立プランナー')),
      body: ContentConstraint(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!Env.hasGeminiApiKey) const _ApiKeyMissingBanner(),
            Text('条件を選んで、1週間分の献立を提案してもらいましょう',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            _SectionLabel('料理ジャンル'),
            SegmentedButton<CuisineStyle>(
              segments: [
                for (final style in CuisineStyle.values)
                  ButtonSegment(value: style, label: Text(style.label)),
              ],
              selected: {_cuisine},
              onSelectionChanged: (selection) =>
                  setState(() => _cuisine = selection.first),
            ),
            const SizedBox(height: 16),
            _SectionLabel('予算'),
            SegmentedButton<BudgetLevel>(
              segments: [
                for (final level in BudgetLevel.values)
                  ButtonSegment(value: level, label: Text(level.label)),
              ],
              selected: {_budget},
              onSelectionChanged: (selection) =>
                  setState(() => _budget = selection.first),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('新作重視'),
              subtitle: const Text('定番よりも目新しい料理を優先します'),
              value: _preferNewDishes,
              onChanged: (value) => setState(() => _preferNewDishes = value),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _extraRequestController,
              decoration: const InputDecoration(
                labelText: 'その他の要望(任意)',
                hintText: '例: 子どもが食べやすいもの、鶏肉多め、アレルギー: えび',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: planState.isLoading ? null : _generate,
              icon: const Icon(Icons.auto_awesome),
              label: Text(planState.isLoading ? '作成中…' : '1週間の献立を作成'),
            ),
            const SizedBox(height: 24),
            _PlanResult(planState: planState),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}

class _ApiKeyMissingBanner extends StatelessWidget {
  const _ApiKeyMissingBanner();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      color: colorScheme.tertiaryContainer,
      child: ListTile(
        leading: Icon(Icons.key_off, color: colorScheme.onTertiaryContainer),
        title: const Text('Gemini APIキーが未設定です'),
        subtitle: const Text('.env.example をコピーして .env を作成し、GEMINI_API_KEY を設定してください。'),
      ),
    );
  }
}

class _PlanResult extends StatelessWidget {
  const _PlanResult({required this.planState});

  final AsyncValue<MealPlan?> planState;

  @override
  Widget build(BuildContext context) {
    return switch (planState) {
      AsyncValue(isLoading: true) => const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: CircularProgressIndicator(),
          ),
        ),
      AsyncValue(value: final MealPlan plan) => Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            // TODO(ui): render markdown properly once a (free, OSS) markdown
            // renderer is approved — plain selectable text for now.
            child: SelectableText(plan.markdown),
          ),
        ),
      // Initial state or error (error details are shown via SnackBar).
      _ => Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              'まだ献立がありません',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
    };
  }
}
