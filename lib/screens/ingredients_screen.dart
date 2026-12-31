import 'package:material_ui/material_ui.dart';

import '../data/seed_recipes.dart';
import '../models/recipe.dart';
import '../state/cooksmart_controller.dart';
import '../theme/cooksmart_theme.dart';

class IngredientsScreen extends StatefulWidget {
  const IngredientsScreen({
    super.key,
    required this.controller,
  });

  final CookSmartController controller;

  @override
  State<IngredientsScreen> createState() => _IngredientsScreenState();
}

class _IngredientsScreenState extends State<IngredientsScreen> {
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _handleAdd() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    widget.controller.addIngredient(text);
    _inputController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final selected = controller.selectedIngredients;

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
              Material(
                color: CookSmartColors.surfaceContainer,
                shape: const CircleBorder(
                  side: BorderSide(color: CookSmartColors.outline),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => controller.selectTab(CookSmartTab.home),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(
                      Icons.arrow_back_rounded,
                      size: 18,
                      color: CookSmartColors.onSurface,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: CookSmartSpace.md),
              Expanded(
                child: Text(
                  "What's in Your Kitchen?",
                  style: CookSmartText.headlineLg(),
                ),
              ),
            ],
          ),
          const SizedBox(height: CookSmartSpace.sm),
          Text(
            'Type ingredients you have on hand to craft an Indian recipe — your everyday masala dabba is ready by default.',
            style: CookSmartText.bodyMd(color: CookSmartColors.onSurfaceMuted),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Ingredient Text Input & Add Action
          Container(
            decoration: BoxDecoration(
              color: CookSmartColors.surfaceContainer,
              borderRadius: BorderRadius.circular(CookSmartRadius.xl),
              border: Border.all(color: CookSmartColors.outline),
            ),
            padding: const EdgeInsets.fromLTRB(
              CookSmartSpace.md,
              CookSmartSpace.sm,
              CookSmartSpace.sm,
              CookSmartSpace.sm,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.kitchen_outlined,
                  size: 18,
                  color: CookSmartColors.onSurfaceMuted,
                ),
                const SizedBox(width: CookSmartSpace.sm),
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleAdd(),
                    style: CookSmartText.bodyMd(color: CookSmartColors.onSurface),
                    cursorColor: CookSmartColors.primary,
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: 'Type an ingredient (e.g. paneer, aloo, bhindi)...',
                      hintStyle: CookSmartText.bodyMd(
                        color: CookSmartColors.onSurfaceMuted,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                ),
                const SizedBox(width: CookSmartSpace.sm),
                Material(
                  color: CookSmartColors.primary,
                  borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                    onTap: _handleAdd,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.lg,
                        vertical: 10,
                      ),
                      child: Text(
                        '+ Add',
                        style: CookSmartText.labelMd(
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

          // Selected Ingredients Chip Area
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
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              'Selected Ingredients',
                              style: CookSmartText.headlineMd(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: CookSmartSpace.sm),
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
                              '${selected.length}',
                              style: CookSmartText.labelMd(
                                color: CookSmartColors.onSurfaceBody,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: CookSmartSpace.sm),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: CookSmartColors.onSurfaceMuted,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: selected.isEmpty
                          ? null
                          : controller.clearIngredients,
                      child: Text(
                        'Clear all',
                        style: CookSmartText.labelMd(
                          color: CookSmartColors.onSurfaceMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: CookSmartSpace.md),
                if (selected.isEmpty)
                  Text(
                    'No ingredients selected yet. Type one above or tap a pantry staple below.',
                    style: CookSmartText.bodyMd(
                      color: CookSmartColors.onSurfaceMuted,
                    ),
                  )
                else
                  Wrap(
                    spacing: CookSmartSpace.sm,
                    runSpacing: CookSmartSpace.sm,
                    children: [
                      for (final ingredient in selected)
                        _SelectedIngredientChip(
                          label: ingredient,
                          onRemove: () => controller.removeIngredient(ingredient),
                        ),
                    ],
                  ),
              ],
            ),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Indian Kitchen Masalas (Default Available)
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
                  children: [
                    const Icon(
                      Icons.local_fire_department_rounded,
                      size: 18,
                      color: CookSmartColors.primary,
                    ),
                    const SizedBox(width: CookSmartSpace.xs),
                    Expanded(
                      child: Text(
                        'Indian Masala Dabba',
                        style: CookSmartText.headlineMd(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: CookSmartSpace.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CookSmartSpace.sm,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: CookSmartColors.primary.withValues(alpha: 0.16),
                        borderRadius:
                            BorderRadius.circular(CookSmartRadius.full),
                      ),
                      child: Text(
                        'Default on',
                        style: CookSmartText.labelSm(
                          color: CookSmartColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: CookSmartSpace.xs),
                Text(
                  'Included automatically in Indian recipes. Tap any masala to toggle.',
                  style: CookSmartText.bodyMd(
                    color: CookSmartColors.onSurfaceMuted,
                  ),
                ),
                const SizedBox(height: CookSmartSpace.md),
                Wrap(
                  spacing: CookSmartSpace.sm,
                  runSpacing: CookSmartSpace.sm,
                  children: [
                    for (final masala in kDefaultIndianMasalas)
                      _PantryStapleChip(
                        label: masala,
                        isAdded: controller.isMasalaSelected(masala),
                        onTap: () => controller.toggleMasala(masala),
                      ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Quick-Add Pantry Staples
          Text(
            'Quick-Add Indian Pantry Staples',
            style: CookSmartText.headlineMd(),
          ),
          const SizedBox(height: CookSmartSpace.md),
          Wrap(
            spacing: CookSmartSpace.sm,
            runSpacing: CookSmartSpace.sm,
            children: [
              for (final staple in kPantryStaples)
                _PantryStapleChip(
                  label: staple,
                  isAdded: selected.any(
                    (item) => item.toLowerCase() == staple.toLowerCase(),
                  ),
                  onTap: () => controller.addIngredient(staple),
                ),
            ],
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Cooking Time Preferences
          Text(
            'Cooking Time',
            style: CookSmartText.headlineMd(),
          ),
          const SizedBox(height: CookSmartSpace.md),
          Row(
            children: [
              Expanded(
                child: _TimePrefButton(
                  label: CookTimePreference.under20.label,
                  icon: Icons.bolt_rounded,
                  isActive:
                      controller.timePreference == CookTimePreference.under20,
                  onTap: () =>
                      controller.setTimePreference(CookTimePreference.under20),
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              Expanded(
                child: _TimePrefButton(
                  label: CookTimePreference.thirtyMin.label,
                  icon: Icons.schedule_rounded,
                  isActive:
                      controller.timePreference == CookTimePreference.thirtyMin,
                  onTap: () =>
                      controller.setTimePreference(CookTimePreference.thirtyMin),
                ),
              ),
              const SizedBox(width: CookSmartSpace.sm),
              Expanded(
                child: _TimePrefButton(
                  label: CookTimePreference.any.label,
                  isActive: controller.timePreference == CookTimePreference.any,
                  onTap: () =>
                      controller.setTimePreference(CookTimePreference.any),
                ),
              ),
            ],
          ),

          const SizedBox(height: CookSmartSpace.xl),

          // Friendly Error Banner (if Gemini API call fails)
          if (controller.generationError != null) ...[
            Container(
              padding: const EdgeInsets.all(CookSmartSpace.md),
              decoration: BoxDecoration(
                color: CookSmartColors.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                border: Border.all(
                  color: CookSmartColors.primary.withValues(alpha: 0.55),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Icon(
                      Icons.error_outline_rounded,
                      size: 18,
                      color: CookSmartColors.primary,
                    ),
                  ),
                  const SizedBox(width: CookSmartSpace.sm),
                  Expanded(
                    child: Text(
                      controller.generationError!,
                      style: CookSmartText.bodyMd(
                        color: CookSmartColors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: CookSmartSpace.xs),
                  GestureDetector(
                    onTap: controller.clearGenerationError,
                    behavior: HitTestBehavior.opaque,
                    child: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: CookSmartColors.onSurfaceMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: CookSmartSpace.md),
          ],

          // Primary CTA: Generate Recipe (powered by Gemini AI)
          SizedBox(
            width: double.infinity,
            child: Material(
              color: controller.isGeneratingRecipe
                  ? CookSmartColors.primary.withValues(alpha: 0.78)
                  : CookSmartColors.primary,
              borderRadius: BorderRadius.circular(CookSmartRadius.lg),
              child: InkWell(
                borderRadius: BorderRadius.circular(CookSmartRadius.lg),
                onTap: controller.isGeneratingRecipe
                    ? null
                    : () {
                        if (_inputController.text.trim().isNotEmpty) {
                          _handleAdd();
                        }
                        controller.generateRecipeFromIngredients();
                      },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CookSmartSpace.xl,
                    vertical: CookSmartSpace.lg,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (controller.isGeneratingRecipe) ...[
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: CookSmartColors.onPrimary,
                          ),
                        ),
                        const SizedBox(width: CookSmartSpace.sm),
                        Flexible(
                          child: Text(
                            'Generating Recipe...',
                            style: CookSmartText.labelLg(
                              color: CookSmartColors.onPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ] else ...[
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: CookSmartColors.onPrimary,
                        ),
                        const SizedBox(width: CookSmartSpace.sm),
                        Text(
                          'Generate Recipe',
                          style: CookSmartText.labelLg(
                            color: CookSmartColors.onPrimary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),

          if (controller.isGeneratingRecipe) ...[
            const SizedBox(height: CookSmartSpace.sm),
            Text(
              'Gemini AI is crafting an authentic Indian recipe from your ingredients & masalas...',
              textAlign: TextAlign.center,
              style: CookSmartText.labelSm(
                color: CookSmartColors.onSurfaceMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SelectedIngredientChip extends StatelessWidget {
  const _SelectedIngredientChip({
    required this.label,
    required this.onRemove,
  });

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: CookSmartSpace.md,
        vertical: CookSmartSpace.sm,
      ),
      decoration: BoxDecoration(
        color: CookSmartColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(CookSmartRadius.full),
        border: Border.all(
          color: CookSmartColors.primary.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: CookSmartColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: CookSmartSpace.sm),
          Text(
            label,
            style: CookSmartText.labelMd(),
          ),
          const SizedBox(width: CookSmartSpace.sm),
          GestureDetector(
            onTap: onRemove,
            behavior: HitTestBehavior.opaque,
            child: const Icon(
              Icons.close_rounded,
              size: 15,
              color: CookSmartColors.onSurfaceMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _PantryStapleChip extends StatelessWidget {
  const _PantryStapleChip({
    required this.label,
    required this.isAdded,
    required this.onTap,
  });

  final String label;
  final bool isAdded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isAdded
          ? CookSmartColors.surfaceContainerHigh
          : CookSmartColors.surfaceContainer,
      shape: StadiumBorder(
        side: BorderSide(
          color: isAdded
              ? CookSmartColors.primary.withValues(alpha: 0.5)
              : CookSmartColors.outline,
        ),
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
              Icon(
                isAdded ? Icons.check_rounded : Icons.add_rounded,
                size: 15,
                color: isAdded
                    ? CookSmartColors.primary
                    : CookSmartColors.onSurfaceMuted,
              ),
              const SizedBox(width: CookSmartSpace.xs),
              Text(
                label,
                style: CookSmartText.labelMd(
                  color: CookSmartColors.onSurfaceBody,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimePrefButton extends StatelessWidget {
  const _TimePrefButton({
    required this.label,
    this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isActive
        ? CookSmartColors.onPrimary
        : CookSmartColors.onSurfaceMuted;

    return Material(
      color: isActive
          ? CookSmartColors.primary
          : CookSmartColors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CookSmartRadius.lg),
        side: isActive
            ? BorderSide.none
            : const BorderSide(color: CookSmartColors.outline),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(CookSmartRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: CookSmartSpace.sm,
            vertical: CookSmartSpace.md,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15, color: fg),
                const SizedBox(width: CookSmartSpace.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  style: CookSmartText.labelMd(color: fg),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
