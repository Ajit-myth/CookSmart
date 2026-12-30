class CookingStep {
  const CookingStep({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;
}

class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.badge,
    required this.categoryChip,
    required this.imageAsset,
    required this.cookTime,
    required this.servings,
    required this.calories,
    required this.rating,
    required this.homeCategories,
    required this.savedTags,
    required this.ingredients,
    required this.steps,
    this.isHeroFeatured = false,
  });

  final String id;
  final String title;
  final String shortTitle;
  final String badge;
  final String categoryChip;
  final String imageAsset;
  final String cookTime;
  final String servings;
  final String calories;
  final String rating;
  final List<String> homeCategories;
  final List<String> savedTags;
  final List<String> ingredients;
  final List<CookingStep> steps;
  final bool isHeroFeatured;
}

enum CookTimePreference {
  under20('Under 20m'),
  thirtyMin('30 min'),
  any('Any');

  const CookTimePreference(this.label);
  final String label;
}

enum CookSmartTab {
  home,
  ingredients,
  recipe,
  saved,
}
