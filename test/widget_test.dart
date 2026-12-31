import 'dart:async';
import 'dart:convert';

import 'package:cooksmart/data/seed_recipes.dart';
import 'package:cooksmart/main.dart';
import 'package:cooksmart/models/recipe.dart';
import 'package:cooksmart/screens/ingredients_screen.dart';
import 'package:cooksmart/services/gemini_recipe_service.dart';
import 'package:cooksmart/state/cooksmart_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

class _FakeGeminiService extends GeminiRecipeService {
  _FakeGeminiService({
    this.completer,
    this.errorToThrow,
  });

  final Completer<Recipe>? completer;
  final GeminiRecipeException? errorToThrow;
  List<String>? capturedIngredients;
  List<String>? capturedMasalas;

  @override
  Future<Recipe> generateRecipe({
    required List<String> ingredients,
    required CookTimePreference timePreference,
    List<String> masalas = kDefaultIndianMasalas,
  }) async {
    capturedIngredients = ingredients;
    capturedMasalas = masalas;
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    if (completer != null) {
      return completer!.future;
    }
    return const Recipe(
      id: 'gemini-indian-1',
      title: 'Dhaba-Style Kadhai Paneer & Aloo Masala',
      shortTitle: 'Kadhai Paneer Masala',
      badge: 'Gemini AI • Indian Kitchen',
      categoryChip: 'Indian',
      imageAsset: 'assets/images/paneer_butter_masala.jpg',
      cookTime: '22 min',
      servings: '3 Servings',
      calories: '440 kcal',
      rating: '4.9',
      homeCategories: ['All', 'Indian', 'Quick Meals'],
      savedTags: ['All Saved', 'Indian', 'Quick', 'AI Crafted'],
      ingredients: [
        '250g Fresh Paneer, cubed',
        '2 Potatoes (Aloo), diced',
        '1/2 tsp Haldi (Turmeric)',
        '1 tsp Garam Masala',
        '1 tsp Jeera (Cumin)',
      ],
      steps: [
        CookingStep(
          title: 'Crackle Jeera & Sauté Masala',
          body: 'Heat oil, crackle cumin seeds, and bhuna onions, tomatoes, and haldi.',
        ),
        CookingStep(
          title: 'Simmer Paneer & Aloo',
          body: 'Fold in paneer and aloo with garam masala and cook until fragrant.',
        ),
      ],
    );
  }
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('GeminiRecipeService defaults prompt to Indian cuisine with masalas',
      () async {
    String? sentBody;
    final mockClient = MockClient((request) async {
      expect(request.url.host, 'generativelanguage.googleapis.com');
      sentBody = request.body;
      return http.Response(
        jsonEncode({
          'candidates': [
            {
              'content': {
                'parts': [
                  {
                    'text': jsonEncode({
                      'title': 'Aloo Gobi Matar Masala',
                      'shortTitle': 'Aloo Gobi Masala',
                      'cookTime': '25 min',
                      'servings': '3 Servings',
                      'calories': '360 kcal',
                      'ingredients': [
                        '2 Potatoes, cubed',
                        '1/2 tsp Haldi (Turmeric)',
                        '1 tsp Garam Masala',
                      ],
                      'steps': [
                        {
                          'title': 'Temper Jeera & Haldi',
                          'body': 'Crackle jeera in hot oil and bloom haldi.',
                        },
                        {
                          'title': 'Steam & Bhuna',
                          'body': 'Cover and cook potatoes until tender, finishing with garam masala.',
                        },
                      ],
                    }),
                  },
                ],
              },
            },
          ],
        }),
        200,
      );
    });

    final service = GeminiRecipeService(apiKey: 'test-key', client: mockClient);
    final recipe = await service.generateRecipe(
      ingredients: const ['Aloo', 'Gobi', 'Onion'],
      timePreference: CookTimePreference.thirtyMin,
    );

    expect(sentBody, contains('Indian recipe'));
    expect(sentBody, contains('Haldi (Turmeric)'));
    expect(sentBody, contains('Garam Masala'));
    expect(recipe.title, 'Aloo Gobi Matar Masala');
    expect(recipe.cookTime, '25 min');
    expect(recipe.servings, '3 Servings');
    expect(recipe.imageAsset, 'assets/images/paneer_butter_masala.jpg');
  });

  testWidgets('Home shows Indian featured recipes and Ingredients includes default masalas',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final completer = Completer<Recipe>();
    final fakeService = _FakeGeminiService(completer: completer);
    final controller = CookSmartController(geminiService: fakeService);
    addTearDown(controller.dispose);

    await tester.pumpWidget(CookSmartApp(controller: controller));
    await tester.pumpAndSettle();

    // Screen 1: Featured Indian recipes visible by default
    expect(find.text('Paneer Butter Masala'), findsOneWidget);
    expect(find.text('Hyderabadi Chicken Dum Biryani'), findsOneWidget);

    // Filter by Indian category
    await tester.tap(find.text('Indian').first);
    await tester.pumpAndSettle();
    expect(find.text('3 picks'), findsOneWidget);

    // Navigate to Screen 2: Ingredients
    await tester.tap(find.text('Ingredients'));
    await tester.pumpAndSettle();

    // Verify Indian Masala Dabba is displayed with default masalas
    expect(find.text('Indian Masala Dabba'), findsOneWidget);
    expect(find.text('Haldi (Turmeric)'), findsOneWidget);
    expect(find.text('Garam Masala'), findsOneWidget);

    // Add an ingredient
    await tester.enterText(find.byType(TextField).last, 'Aloo');
    await tester.tap(find.text('+ Add'));
    await tester.pumpAndSettle();
    expect(find.text('Aloo'), findsOneWidget);

    // Scroll to Generate Recipe and tap
    final ingredientsScrollable = find
        .descendant(
          of: find.byType(IngredientsScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Generate Recipe'),
      300,
      scrollable: ingredientsScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate Recipe'));
    await tester.pump();

    // Verify loading state and that default Indian masalas were sent
    expect(find.text('Generating Recipe...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(fakeService.capturedMasalas, contains('Haldi (Turmeric)'));
    expect(fakeService.capturedMasalas, contains('Garam Masala'));

    // Complete Gemini response
    completer.complete(
      await _FakeGeminiService().generateRecipe(
        ingredients: const ['Paneer', 'Aloo'],
        timePreference: CookTimePreference.thirtyMin,
      ),
    );
    await tester.pumpAndSettle();

    // Verify Screen 3: AI Indian recipe displayed
    expect(find.text('Dhaba-Style Kadhai Paneer & Aloo Masala'), findsOneWidget);
    expect(find.text('22 min'), findsOneWidget);
    expect(find.text('3 Servings'), findsOneWidget);

    // Save the AI-generated Indian recipe
    final saveBtn = find.text('Save Recipe');
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();
    expect(find.text('Saved to Cookbook'), findsOneWidget);

    // Verify in Screen 4: Saved Recipes Grid (6 seed + 1 new = 7 recipes)
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('7 recipes'), findsOneWidget);
  });

  testWidgets('Shows friendly error message when Gemini API fails',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = CookSmartController(
      geminiService: _FakeGeminiService(
        errorToThrow: const GeminiRecipeException(
          "Couldn't reach Gemini AI right now. Check your internet connection and try again.",
        ),
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(CookSmartApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ingredients'));
    await tester.pumpAndSettle();
    final ingredientsScrollable = find
        .descendant(
          of: find.byType(IngredientsScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Generate Recipe'),
      300,
      scrollable: ingredientsScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate Recipe'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        "Couldn't reach Gemini AI right now. Check your internet connection and try again.",
      ),
      findsOneWidget,
    );
  });
}
