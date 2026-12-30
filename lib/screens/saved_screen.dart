import 'package:material_ui/material_ui.dart';

import '../data/seed_recipes.dart';
import '../models/recipe.dart';
import '../state/cooksmart_controller.dart';
import '../theme/cooksmart_theme.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.controller,
  });

  final CookSmartController controller;

  @override
  Widget build(BuildContext context) {
    final recipes = controller.savedRecipes;
    final countLabel =
        recipes.length == 1 ? '1 recipe' : '${recipes.length} recipes';

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          CookSmartSpace.xl,
          CookSmartSpace.xl,
          CookSmartSpace.xl,
          CookSmartSpace.xxl,
        ),
        children: [
          // Top Header
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Saved Recipes',
                        style: CookSmartText.headlineLg(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: CookSmartSpace.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.sm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: CookSmartColors.surfaceContainerHigh,
                        borderRadius:
                            BorderRadius.circular(CookSmartRadius.full),
                        border: Border.all(color: CookSmartColors.outline),
                      ),
                      child: Text(
                        countLabel,
                        style: CookSmartText.labelMd(
                          color: CookSmartColors.onSurfaceMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              Material(
                color: CookSmartColors.primary,
                shape: const StadiumBorder(),
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  onTap: () => controller.selectTab(CookSmartTab.ingredients),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: CookSmartSpace.md,
                      vertical: CookSmartSpace.sm,
                    ),
                    child: Text(
                      '+ Generate',
                      style: CookSmartText.labelMd(
                        color: CookSmartColors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Filter Pills Strip
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kSavedFilters.length,
              separatorBuilder: (_, _) => const SizedBox(width: CookSmartSpace.sm),
              itemBuilder: (context, index) {
                final filter = kSavedFilters[index];
                final active = controller.selectedSavedFilter == filter;
                return Material(
                  color: active
                      ? CookSmartColors.primary
                      : CookSmartColors.surfaceContainer,
                  shape: StadiumBorder(
                    side: active
                        ? BorderSide.none
                        : const BorderSide(color: CookSmartColors.outline),
                  ),
                  child: InkWell(
                    customBorder: const StadiumBorder(),
                    onTap: () => controller.selectSavedFilter(filter),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.lg,
                        vertical: CookSmartSpace.sm,
                      ),
                      child: Center(
                        child: Text(
                          filter,
                          style: CookSmartText.labelMd(
                            color: active
                                ? CookSmartColors.onPrimary
                                : CookSmartColors.onSurfaceMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Saved Recipes 2-Column Grid
          if (recipes.isEmpty)
            Container(
              padding: const EdgeInsets.all(CookSmartSpace.xxl),
              decoration: BoxDecoration(
                color: CookSmartColors.surfaceContainer,
                borderRadius: BorderRadius.circular(CookSmartRadius.xl),
                border: Border.all(color: CookSmartColors.outline),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.bookmark_outline_rounded,
                    size: 28,
                    color: CookSmartColors.onSurfaceMuted,
                  ),
                  const SizedBox(height: CookSmartSpace.sm),
                  Text(
                    'No saved recipes match this filter yet. Tap a bookmark on any recipe or generate a new dish.',
                    textAlign: TextAlign.center,
                    style: CookSmartText.bodyMd(
                      color: CookSmartColors.onSurfaceMuted,
                    ),
                  ),
                ],
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recipes.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: CookSmartSpace.md,
                mainAxisSpacing: CookSmartSpace.md,
                mainAxisExtent: 214,
              ),
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return _SavedRecipeGridCard(
                  recipe: recipe,
                  onOpen: () => controller.openRecipe(recipe.id),
                  onUnsave: () => controller.toggleSaved(recipe.id),
                );
              },
            ),

          const SizedBox(height: CookSmartSpace.xl),

          // Quick-Generate Prompt Card
          Container(
            padding: const EdgeInsets.all(CookSmartSpace.lg),
            decoration: BoxDecoration(
              color: CookSmartColors.surfaceContainer,
              borderRadius: BorderRadius.circular(CookSmartRadius.xl),
              border: Border.all(color: CookSmartColors.outline),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Craving something new?',
                        style: CookSmartText.titleMd(),
                      ),
                      const SizedBox(height: CookSmartSpace.xs),
                      Text(
                        'Turn your pantry ingredients into a custom dish.',
                        style: CookSmartText.bodyMd(
                          color: CookSmartColors.onSurfaceMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: CookSmartSpace.md),
                Material(
                  color: CookSmartColors.primary,
                  borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                    onTap: () => controller.selectTab(CookSmartTab.ingredients),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.md,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.auto_awesome_rounded,
                            size: 15,
                            color: CookSmartColors.onPrimary,
                          ),
                          const SizedBox(width: CookSmartSpace.xs),
                          Text(
                            'Cook',
                            style: CookSmartText.labelMd(
                              color: CookSmartColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedRecipeGridCard extends StatelessWidget {
  const _SavedRecipeGridCard({
    required this.recipe,
    required this.onOpen,
    required this.onUnsave,
  });

  final Recipe recipe;
  final VoidCallback onOpen;
  final VoidCallback onUnsave;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CookSmartColors.surfaceContainer,
        borderRadius: BorderRadius.circular(CookSmartRadius.xl),
        border: Border.all(color: CookSmartColors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onOpen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 112,
                    width: double.infinity,
                    child: Image.asset(
                      recipe.imageAsset,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(CookSmartSpace.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            recipe.shortTitle,
                            style: CookSmartText.titleMd(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.schedule_rounded,
                                size: 13,
                                color: CookSmartColors.onSurfaceMuted,
                              ),
                              const SizedBox(width: CookSmartSpace.xs),
                              Flexible(
                                child: Text(
                                  recipe.cookTime,
                                  style: CookSmartText.labelSm(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text('·', style: CookSmartText.labelSm()),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.star_rounded,
                                size: 13,
                                color: CookSmartColors.primary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                recipe.rating,
                                style: CookSmartText.labelSm(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: CookSmartSpace.sm,
            right: CookSmartSpace.sm,
            child: Material(
              color: CookSmartColors.surfaceContainer.withValues(alpha: 0.9),
              shape: const CircleBorder(
                side: BorderSide(color: CookSmartColors.outline),
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onUnsave,
                child: const SizedBox(
                  width: 32,
                  height: 32,
                  child: Icon(
                    Icons.bookmark_rounded,
                    size: 16,
                    color: CookSmartColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
