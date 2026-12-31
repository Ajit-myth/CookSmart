import 'package:flutter/foundation.dart';

import '../data/seed_recipes.dart';
import '../models/recipe.dart';
import '../services/gemini_recipe_service.dart';

class CookSmartController extends ChangeNotifier {
  CookSmartController({GeminiRecipeService? geminiService})
      : _geminiService = geminiService ?? GeminiRecipeService() {
    for (final recipe in kSeedRecipes) {
      _recipesById[recipe.id] = recipe;
    }
  }

  final GeminiRecipeService _geminiService;
  final Map<String, Recipe> _recipesById = {};
  final List<String> _savedIds = [
    'paneer-butter-masala',
    'chicken-dum-biryani',
    'garlic-dal-tadka',
    'ramen',
    'tuscan-pasta',
    'honey-soy-salmon',
  ];

  CookSmartTab _currentTab = CookSmartTab.home;
  CookSmartTab _previousTabBeforeRecipe = CookSmartTab.home;
  String _activeRecipeId = 'paneer-butter-masala';

  // Home state
  String _searchQuery = '';
  String _selectedHomeCategory = 'All';

  // Ingredients & Gemini AI generation state (Indian kitchen defaults)
  final List<String> _selectedIngredients =
      List<String>.from(kStarterIngredients);
  final List<String> _selectedMasalas =
      List<String>.from(kDefaultIndianMasalas);
  CookTimePreference _timePreference = CookTimePreference.thirtyMin;
  bool _isGeneratingRecipe = false;
  String? _generationError;

  // Recipe checklist state per recipe ID
  final Map<String, Set<int>> _checkedIngredientsByRecipe = {};

  // Saved state
  String _selectedSavedFilter = 'All Saved';

  CookSmartTab get currentTab => _currentTab;
  CookSmartTab get previousTabBeforeRecipe => _previousTabBeforeRecipe;
  String get searchQuery => _searchQuery;
  String get selectedHomeCategory => _selectedHomeCategory;
  List<String> get selectedIngredients => List.unmodifiable(_selectedIngredients);
  List<String> get selectedMasalas => List.unmodifiable(_selectedMasalas);
  CookTimePreference get timePreference => _timePreference;
  bool get isGeneratingRecipe => _isGeneratingRecipe;
  String? get generationError => _generationError;
  String get selectedSavedFilter => _selectedSavedFilter;

  Recipe get activeRecipe =>
      _recipesById[_activeRecipeId] ?? kSeedRecipes.first;

  List<Recipe> get featuredHomeRecipes {
    const homeIds = [
      'paneer-butter-masala',
      'chicken-dum-biryani',
      'garlic-dal-tadka',
      'ramen',
      'tuscan-pasta',
      'honey-soy-salmon',
      'chipotle-chicken-bowl',
    ];
    final q = _searchQuery.trim().toLowerCase();
    return homeIds
        .map((id) => _recipesById[id]!)
        .where((recipe) {
          final matchesCategory = _selectedHomeCategory == 'All' ||
              recipe.homeCategories.contains(_selectedHomeCategory);
          final matchesQuery =
              q.isEmpty || recipe.title.toLowerCase().contains(q);
          return matchesCategory && matchesQuery;
        })
        .toList();
  }

  List<Recipe> get savedRecipes {
    return _savedIds
        .map((id) => _recipesById[id])
        .whereType<Recipe>()
        .where((recipe) =>
            _selectedSavedFilter == 'All Saved' ||
            recipe.savedTags.contains(_selectedSavedFilter))
        .toList();
  }

  int get totalSavedCount => _savedIds.length;

  bool isSaved(String recipeId) => _savedIds.contains(recipeId);

  bool isMasalaSelected(String masala) => _selectedMasalas.contains(masala);

  Set<int> checkedIndicesFor(String recipeId) =>
      _checkedIngredientsByRecipe[recipeId] ?? const {};

  void selectTab(CookSmartTab tab) {
    if (_currentTab == tab) return;
    if (tab == CookSmartTab.recipe) {
      _previousTabBeforeRecipe = _currentTab;
    }
    _currentTab = tab;
    notifyListeners();
  }

  void openRecipe(String recipeId) {
    if (_recipesById.containsKey(recipeId)) {
      _previousTabBeforeRecipe = _currentTab == CookSmartTab.recipe
          ? _previousTabBeforeRecipe
          : _currentTab;
      _activeRecipeId = recipeId;
      _currentTab = CookSmartTab.recipe;
      notifyListeners();
    }
  }

  void goBackFromRecipe() {
    _currentTab = _previousTabBeforeRecipe == CookSmartTab.recipe
        ? CookSmartTab.ingredients
        : _previousTabBeforeRecipe;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void selectHomeCategory(String category) {
    if (_selectedHomeCategory == category) return;
    _selectedHomeCategory = category;
    notifyListeners();
  }

  void selectSavedFilter(String filter) {
    if (_selectedSavedFilter == filter) return;
    _selectedSavedFilter = filter;
    notifyListeners();
  }

  void toggleSaved(String recipeId) {
    if (_savedIds.contains(recipeId)) {
      _savedIds.remove(recipeId);
    } else {
      _savedIds.insert(0, recipeId);
    }
    notifyListeners();
  }

  void addIngredient(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return;
    final exists = _selectedIngredients
        .any((item) => item.toLowerCase() == trimmed.toLowerCase());
    if (exists) return;
    _selectedIngredients.add(trimmed);
    _generationError = null;
    notifyListeners();
  }

  void removeIngredient(String ingredient) {
    _selectedIngredients.remove(ingredient);
    notifyListeners();
  }

  void clearIngredients() {
    _selectedIngredients.clear();
    _generationError = null;
    notifyListeners();
  }

  void toggleMasala(String masala) {
    if (_selectedMasalas.contains(masala)) {
      _selectedMasalas.remove(masala);
    } else {
      _selectedMasalas.add(masala);
    }
    notifyListeners();
  }

  void clearGenerationError() {
    if (_generationError == null) return;
    _generationError = null;
    notifyListeners();
  }

  void setTimePreference(CookTimePreference pref) {
    if (_timePreference == pref) return;
    _timePreference = pref;
    notifyListeners();
  }

  void toggleIngredientChecked(String recipeId, int index) {
    final current = _checkedIngredientsByRecipe.putIfAbsent(
      recipeId,
      () => <int>{},
    );
    if (!current.add(index)) {
      current.remove(index);
    }
    notifyListeners();
  }

  Future<bool> generateRecipeFromIngredients() async {
    if (_isGeneratingRecipe) return false;

    if (_selectedIngredients.isEmpty) {
      _generationError =
          'Add at least one ingredient before generating a recipe.';
      notifyListeners();
      return false;
    }

    _isGeneratingRecipe = true;
    _generationError = null;
    notifyListeners();

    try {
      final generated = await _geminiService.generateRecipe(
        ingredients: List<String>.from(_selectedIngredients),
        timePreference: _timePreference,
        masalas: List<String>.from(_selectedMasalas),
      );

      _recipesById[generated.id] = generated;
      _checkedIngredientsByRecipe.remove(generated.id);
      _previousTabBeforeRecipe = CookSmartTab.ingredients;
      _activeRecipeId = generated.id;
      _currentTab = CookSmartTab.recipe;
      _isGeneratingRecipe = false;
      notifyListeners();
      return true;
    } on GeminiRecipeException catch (e) {
      _generationError = e.userMessage;
      _isGeneratingRecipe = false;
      notifyListeners();
      return false;
    } catch (_) {
      _generationError =
          'Something went wrong while generating your recipe. Please try again.';
      _isGeneratingRecipe = false;
      notifyListeners();
      return false;
    }
  }
}
