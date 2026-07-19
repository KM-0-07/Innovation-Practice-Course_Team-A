import 'package:go_router/go_router.dart';

import '../core/widgets/responsive_scaffold.dart';
import '../features/inventory/presentation/inventory_screen.dart';
import '../features/meal_planner/presentation/meal_planner_screen.dart';
import '../features/recipe_image/presentation/recipe_image_screen.dart';

abstract final class AppRoutes {
  static const mealPlanner = '/meal-planner';
  static const recipeImage = '/recipe-image';
  static const inventory = '/inventory';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.mealPlanner,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          ResponsiveScaffold(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.mealPlanner,
              builder: (context, state) => const MealPlannerScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.recipeImage,
              builder: (context, state) => const RecipeImageScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.inventory,
              builder: (context, state) => const InventoryScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
