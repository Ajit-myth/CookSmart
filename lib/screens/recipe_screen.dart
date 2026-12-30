import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../state/cooksmart_controller.dart';
import '../theme/cooksmart_theme.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({
    super.key,
    required this.controller,
  });

  final CookSmartController controller;

  @override
  Widget build(BuildContext context) {
    final recipe = controller.activeRecipe;
    final isSaved = controller.isSaved(recipe.id);
    final checked = controller.checkedIndicesFor(recipe.id);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: CookSmartSpace.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Dish Header
          SizedBox(
            height: 256,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  recipe.imageAsset,
                  fit: BoxFit.cover,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        CookSmartColors.surface,
                        Color(0x660E0D0D),
                        Color(0x990E0D0D),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      CookSmartSpace.xl,
                      CookSmartSpace.md,
                      CookSmartSpace.xl,
                      0,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _HeroCircleAction(
                            icon: Icons.arrow_back_rounded,
                            color: CookSmartColors.onSurface,
                            tooltip: 'Back',
                            onTap: controller.goBackFromRecipe,
                          ),
                          _HeroCircleAction(
                            icon: isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_outline_rounded,
                            color: isSaved
                                ? CookSmartColors.primary
                                : CookSmartColors.onSurface,
                            tooltip:
                                isSaved ? 'Remove bookmark' : 'Bookmark recipe',
                            onTap: () => controller.toggleSaved(recipe.id),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main Content Body
          Transform.translate(
            offset: const Offset(0, -14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: CookSmartSpace.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // AI Crafted badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: CookSmartSpace.md,
                      vertical: CookSmartSpace.xs,
                    ),
                    decoration: BoxDecoration(
                      color: CookSmartColors.primary,
                      borderRadius: BorderRadius.circular(CookSmartRadius.full),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 14,
                          color: CookSmartColors.onPrimary,
                        ),
                        const SizedBox(width: CookSmartSpace.xs),
                        Flexible(
                          child: Text(
                            recipe.badge,
                            style: CookSmartText.labelSm(
                              color: CookSmartColors.onPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: CookSmartSpace.md),

                  // Recipe Name
                  Text(
                    recipe.title,
                    style: CookSmartText.headlineLg(),
                  ),

                  const SizedBox(height: CookSmartSpace.md),

                  // 3-item Metadata Strip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: CookSmartSpace.md,
                    ),
                    decoration: BoxDecoration(
                      color: CookSmartColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(CookSmartRadius.xl),
                      border: Border.all(color: CookSmartColors.outline),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                            child: _MetaStat(
                              icon: Icons.schedule_rounded,
                              label: recipe.cookTime,
                            ),
                          ),
                          const VerticalDivider(
                            color: CookSmartColors.outline,
                            width: 1,
                            thickness: 1,
                          ),
                          Expanded(
                            child: _MetaStat(
                              icon: Icons.restaurant_rounded,
                              label: recipe.servings,
                            ),
                          ),
                          const VerticalDivider(
                            color: CookSmartColors.outline,
                            width: 1,
                            thickness: 1,
                          ),
                          Expanded(
                            child: _MetaStat(
                              icon: Icons.local_fire_department_rounded,
                              label: recipe.calories,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: CookSmartSpace.xl),

                  // Save Recipe CTA + View Saved Button
                  Row(
                    children: [
                      Expanded(
                        child: Material(
                          color: CookSmartColors.primary,
                          borderRadius:
                              BorderRadius.circular(CookSmartRadius.lg),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(CookSmartRadius.lg),
                            onTap: () => controller.toggleSaved(recipe.id),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: CookSmartSpace.lg,
                                vertical: 14,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isSaved
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_outline_rounded,
                                    size: 18,
                                    color: CookSmartColors.onPrimary,
                                  ),
                                  const SizedBox(width: CookSmartSpace.sm),
                                  Flexible(
                                    child: Text(
                                      isSaved
                                          ? 'Saved to Cookbook'
                                          : 'Save Recipe',
                                      style: CookSmartText.labelLg(
                                        color: CookSmartColors.onPrimary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: CookSmartSpace.md),
                      Material(
                        color: CookSmartColors.surfaceContainer,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(CookSmartRadius.lg),
                          side: const BorderSide(color: CookSmartColors.outline),
                        ),
                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(CookSmartRadius.lg),
                          onTap: () => controller.selectTab(CookSmartTab.saved),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: CookSmartSpace.lg,
                              vertical: 14,
                            ),
                            child: Text(
                              'View Saved',
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceBody,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: CookSmartSpace.xl),

                  // Ingredients List Card
                  Container(
                    padding: const EdgeInsets.all(CookSmartSpace.lg),
                    decoration: BoxDecoration(
                      color: CookSmartColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(CookSmartRadius.xl),
                      border: Border.all(color: CookSmartColors.outline),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Expanded(
                              child: Text(
                                'Ingredients • ${recipe.ingredients.length} items',
                                style: CookSmartText.headlineMd(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: CookSmartSpace.sm),
                            Text(
                              '${checked.length}/${recipe.ingredients.length} ready',
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceMuted,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: CookSmartSpace.md),
                        for (var i = 0; i < recipe.ingredients.length; i++) ...[
                          _IngredientCheckRow(
                            text: recipe.ingredients[i],
                            isChecked: checked.contains(i),
                            onTap: () =>
                                controller.toggleIngredientChecked(recipe.id, i),
                          ),
                          if (i < recipe.ingredients.length - 1)
                            const Divider(
                              color: CookSmartColors.outline,
                              height: 1,
                              thickness: 1,
                            ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: CookSmartSpace.xl),

                  // Step-by-Step Cooking Instructions
                  Text(
                    'Cooking Instructions',
                    style: CookSmartText.headlineMd(),
                  ),
                  const SizedBox(height: CookSmartSpace.md),
                  for (var i = 0; i < recipe.steps.length; i++) ...[
                    _CookingStepCard(
                      stepNumber: i + 1,
                      step: recipe.steps[i],
                    ),
                    if (i < recipe.steps.length - 1)
                      const SizedBox(height: CookSmartSpace.md),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCircleAction extends StatelessWidget {
  const _HeroCircleAction({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: CookSmartColors.surfaceContainer.withValues(alpha: 0.9),
        shape: const CircleBorder(
          side: BorderSide(color: CookSmartColors.outline),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, size: 19, color: color),
          ),
        ),
      ),
    );
  }
}

class _MetaStat extends StatelessWidget {
  const _MetaStat({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: CookSmartColors.primary),
        const SizedBox(height: CookSmartSpace.xs),
        Text(
          label,
          style: CookSmartText.labelMd(),
        ),
      ],
    );
  }
}

class _IngredientCheckRow extends StatelessWidget {
  const _IngredientCheckRow({
    required this.text,
    required this.isChecked,
    required this.onTap,
  });

  final String text;
  final bool isChecked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(CookSmartRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color:
                    isChecked ? CookSmartColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isChecked
                      ? CookSmartColors.primary
                      : CookSmartColors.onSurfaceMuted,
                  width: 1.5,
                ),
              ),
              child: isChecked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 13,
                      color: CookSmartColors.onPrimary,
                    )
                  : null,
            ),
            const SizedBox(width: CookSmartSpace.md),
            Expanded(
              child: Text(
                text,
                style: CookSmartText.bodyMd(
                  color: isChecked
                      ? CookSmartColors.onSurfaceMuted
                      : CookSmartColors.onSurfaceBody,
                ).copyWith(
                  decoration: isChecked
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: CookSmartColors.onSurfaceMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CookingStepCard extends StatelessWidget {
  const _CookingStepCard({
    required this.stepNumber,
    required this.step,
  });

  final int stepNumber;
  final CookingStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(CookSmartSpace.lg),
      decoration: BoxDecoration(
        color: CookSmartColors.surfaceContainer,
        borderRadius: BorderRadius.circular(CookSmartRadius.xl),
        border: Border.all(color: CookSmartColors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: CookSmartColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$stepNumber',
              style: CookSmartText.labelMd(color: CookSmartColors.onPrimary),
            ),
          ),
          const SizedBox(width: CookSmartSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: CookSmartText.titleMd(),
                ),
                const SizedBox(height: CookSmartSpace.xs),
                Text(
                  step.body,
                  style: CookSmartText.bodyMd(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
