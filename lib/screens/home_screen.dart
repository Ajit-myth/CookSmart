import 'package:material_ui/material_ui.dart';

import '../data/seed_recipes.dart';
import '../models/recipe.dart';
import '../state/cooksmart_controller.dart';
import '../theme/cooksmart_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.controller,
  });

  final CookSmartController controller;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.controller.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final recipes = controller.featuredHomeRecipes;
    final heroRecipe =
        recipes.where((r) => r.isHeroFeatured).cast<Recipe?>().firstOrNull;
    final listRecipes = recipes.where((r) => !r.isHeroFeatured).toList();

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
          // Top Mobile Header
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: CookSmartColors.primary,
                  borderRadius: BorderRadius.circular(CookSmartRadius.md),
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: CookSmartColors.onPrimary,
                  size: 20,
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              Expanded(
                child: Text(
                  'CookSmart',
                  style: CookSmartText.headlineLg(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              _QuickCookPill(
                onTap: () => controller.selectTab(CookSmartTab.ingredients),
              ),
            ],
          ),
          const SizedBox(height: CookSmartSpace.sm),
          Text(
            'What are we cooking tonight?',
            style: CookSmartText.bodyMd(color: CookSmartColors.onSurfaceMuted),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: CookSmartColors.surfaceContainer,
              borderRadius: BorderRadius.circular(CookSmartRadius.lg),
              border: Border.all(color: CookSmartColors.outline),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: CookSmartSpace.md,
              vertical: 6,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: CookSmartColors.onSurfaceMuted,
                  size: 20,
                ),
                const SizedBox(width: CookSmartSpace.sm),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: controller.setSearchQuery,
                    style: CookSmartText.bodyMd(color: CookSmartColors.onSurface),
                    cursorColor: CookSmartColors.primary,
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: 'Search recipes, dishes, or cravings...',
                      hintStyle: CookSmartText.bodyMd(
                        color: CookSmartColors.onSurfaceMuted,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                ),
                if (controller.searchQuery.isNotEmpty)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: CookSmartColors.onSurfaceMuted,
                    ),
                    onPressed: () {
                      _searchController.clear();
                      controller.setSearchQuery('');
                    },
                  ),
                const SizedBox(width: CookSmartSpace.xs),
                Tooltip(
                  message: 'Match recipes by ingredients',
                  child: Material(
                    color: CookSmartColors.primary,
                    borderRadius: BorderRadius.circular(CookSmartRadius.md),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(CookSmartRadius.md),
                      onTap: () =>
                          controller.selectTab(CookSmartTab.ingredients),
                      child: const SizedBox(
                        width: 34,
                        height: 34,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: CookSmartColors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Food Categories Strip
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kHomeCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: CookSmartSpace.sm),
              itemBuilder: (context, index) {
                final category = kHomeCategories[index];
                final isSelected = controller.selectedHomeCategory == category;
                return _CategoryPill(
                  label: category,
                  isSelected: isSelected,
                  onTap: () => controller.selectHomeCategory(category),
                );
              },
            ),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Featured Recipes Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  'Featured Recipes',
                  style: CookSmartText.headlineMd(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              Text(
                '${recipes.length} ${recipes.length == 1 ? 'pick' : 'picks'}',
                style: CookSmartText.labelMd(
                  color: CookSmartColors.onSurfaceMuted,
                ),
              ),
            ],
          ),

          const SizedBox(height: CookSmartSpace.lg),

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
                    Icons.restaurant_rounded,
                    size: 28,
                    color: CookSmartColors.onSurfaceMuted,
                  ),
                  const SizedBox(height: CookSmartSpace.sm),
                  Text(
                    'No matching featured recipes. Try another category or tap Quick Cook to match your ingredients.',
                    textAlign: TextAlign.center,
                    style: CookSmartText.bodyMd(
                      color: CookSmartColors.onSurfaceMuted,
                    ),
                  ),
                ],
              ),
            )
          else ...[
            if (heroRecipe != null) ...[
              _HeroRecipeCard(
                recipe: heroRecipe,
                isSaved: controller.isSaved(heroRecipe.id),
                onOpen: () => controller.openRecipe(heroRecipe.id),
                onToggleSave: () => controller.toggleSaved(heroRecipe.id),
              ),
              const SizedBox(height: CookSmartSpace.md),
            ],
            for (var i = 0; i < listRecipes.length; i++) ...[
              _FeaturedRecipeRowCard(
                recipe: listRecipes[i],
                isSaved: controller.isSaved(listRecipes[i].id),
                onOpen: () => controller.openRecipe(listRecipes[i].id),
                onToggleSave: () => controller.toggleSaved(listRecipes[i].id),
              ),
              if (i < listRecipes.length - 1)
                const SizedBox(height: CookSmartSpace.md),
            ],
          ],
        ],
      ),
    );
  }
}

class _QuickCookPill extends StatelessWidget {
  const _QuickCookPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CookSmartColors.surfaceContainer,
      shape: StadiumBorder(
        side: const BorderSide(color: CookSmartColors.outline),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: CookSmartSpace.md,
            vertical: CookSmartSpace.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.soup_kitchen_outlined,
                size: 16,
                color: CookSmartColors.primary,
              ),
              const SizedBox(width: CookSmartSpace.xs),
              Text(
                'Quick Cook',
                style: CookSmartText.labelMd(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? CookSmartColors.primary
          : CookSmartColors.surfaceContainer,
      shape: StadiumBorder(
        side: isSelected
            ? BorderSide.none
            : const BorderSide(color: CookSmartColors.outline),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: CookSmartSpace.lg,
            vertical: CookSmartSpace.sm,
          ),
          child: Center(
            child: Text(
              label,
              style: CookSmartText.labelMd(
                color: isSelected
                    ? CookSmartColors.onPrimary
                    : CookSmartColors.onSurfaceMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroRecipeCard extends StatelessWidget {
  const _HeroRecipeCard({
    required this.recipe,
    required this.isSaved,
    required this.onOpen,
    required this.onToggleSave,
  });

  final Recipe recipe;
  final bool isSaved;
  final VoidCallback onOpen;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 224,
      decoration: BoxDecoration(
        color: CookSmartColors.surfaceContainer,
        borderRadius: BorderRadius.circular(CookSmartRadius.xl),
        border: Border.all(color: CookSmartColors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onOpen,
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
                          Color(0x990E0D0D),
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: CookSmartSpace.md,
                    left: CookSmartSpace.md,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.md,
                        vertical: CookSmartSpace.xs,
                      ),
                      decoration: BoxDecoration(
                        color: CookSmartColors.primary,
                        borderRadius:
                            BorderRadius.circular(CookSmartRadius.full),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.local_fire_department_rounded,
                            size: 14,
                            color: CookSmartColors.onPrimary,
                          ),
                          const SizedBox(width: CookSmartSpace.xs),
                          Text(
                            recipe.badge,
                            style: CookSmartText.labelSm(
                              color: CookSmartColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: CookSmartSpace.lg,
                    right: 60,
                    bottom: CookSmartSpace.md,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          recipe.title,
                          style: CookSmartText.headlineMd(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: CookSmartSpace.xs),
                        Row(
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              size: 15,
                              color: CookSmartColors.primary,
                            ),
                            const SizedBox(width: CookSmartSpace.xs),
                            Text(
                              recipe.cookTime,
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceBody,
                              ),
                            ),
                            const SizedBox(width: CookSmartSpace.sm),
                            Text(
                              '·',
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceBody,
                              ),
                            ),
                            const SizedBox(width: CookSmartSpace.sm),
                            const Icon(
                              Icons.star_rounded,
                              size: 15,
                              color: CookSmartColors.primary,
                            ),
                            const SizedBox(width: CookSmartSpace.xs),
                            Text(
                              recipe.rating,
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceBody,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: CookSmartSpace.md,
            bottom: CookSmartSpace.md,
            child: _BookmarkCircleButton(
              size: 40,
              isSaved: isSaved,
              onTap: onToggleSave,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedRecipeRowCard extends StatelessWidget {
  const _FeaturedRecipeRowCard({
    required this.recipe,
    required this.isSaved,
    required this.onOpen,
    required this.onToggleSave,
  });

  final Recipe recipe;
  final bool isSaved;
  final VoidCallback onOpen;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CookSmartColors.surfaceContainer,
        borderRadius: BorderRadius.circular(CookSmartRadius.xl),
        border: Border.all(color: CookSmartColors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(CookSmartSpace.md),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                  child: Image.asset(
                    recipe.imageAsset,
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: CookSmartSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: CookSmartSpace.sm,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: CookSmartColors.surfaceContainerHigh,
                          borderRadius:
                              BorderRadius.circular(CookSmartRadius.full),
                        ),
                        child: Text(
                          recipe.categoryChip,
                          style: CookSmartText.labelSm(
                            color: CookSmartColors.onSurfaceBody,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        recipe.title,
                        style: CookSmartText.titleMd(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: CookSmartColors.onSurfaceMuted,
                          ),
                          const SizedBox(width: CookSmartSpace.xs),
                          Text(
                            recipe.cookTime,
                            style: CookSmartText.labelMd(
                              color: CookSmartColors.onSurfaceMuted,
                            ),
                          ),
                          const SizedBox(width: CookSmartSpace.sm),
                          Text(
                            '·',
                            style: CookSmartText.labelMd(
                              color: CookSmartColors.onSurfaceMuted,
                            ),
                          ),
                          const SizedBox(width: CookSmartSpace.sm),
                          const Icon(
                            Icons.star_rounded,
                            size: 14,
                            color: CookSmartColors.primary,
                          ),
                          const SizedBox(width: CookSmartSpace.xs),
                          Text(
                            recipe.rating,
                            style: CookSmartText.labelMd(
                              color: CookSmartColors.onSurfaceMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: CookSmartSpace.sm),
                _BookmarkCircleButton(
                  size: 36,
                  isSaved: isSaved,
                  onTap: onToggleSave,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BookmarkCircleButton extends StatelessWidget {
  const _BookmarkCircleButton({
    required this.size,
    required this.isSaved,
    required this.onTap,
  });

  final double size;
  final bool isSaved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CookSmartColors.surfaceContainerHigh,
      shape: const CircleBorder(
        side: BorderSide(color: CookSmartColors.outline),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            isSaved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
            size: 18,
            color: isSaved
                ? CookSmartColors.primary
                : CookSmartColors.onSurfaceMuted,
          ),
        ),
      ),
    );
  }
}
