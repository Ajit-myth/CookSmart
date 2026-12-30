import 'dart:async';
import 'dart:convert';

import 'package:cooksmart/main.dart';
import 'package:cooksmart/models/recipe.dart';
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

  @override
  Future<Recipe> generateRecipe({
    required List<String> ingredients,
    required CookTimePreference timePreference,
  }) async {
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    if (completer != null) {
      return completer!.future;
    }
    return const Recipe(
      id: 'gemini-test-1',
      title: 'Roasted Mushroom & Garlic Herb Skillet',
      shortTitle: 'Mushroom Garlic Skillet',
      badge: 'Gemini AI • 5 Ingredients',
      categoryChip: 'AI Crafted',
      imageAsset: 'assets/images/skillet_chicken_hero.jpg',
      cookTime: '22 min',
      servings: '3 Servings',
      calories: '440 kcal',
      rating: '4.9',
      homeCategories: ['All', 'Quick Meals'],
      savedTags: ['All Saved', 'Quick', 'AI Crafted'],
      ingredients: [
        '250g Cremini Mushrooms, sliced',
        '2 Chicken Breasts, diced',
        '4 cloves Garlic, minced',
        '1 cup Cherry Tomatoes, halved',
        '1/2 cup Fresh Basil leaves',
      ],
      steps: [
        CookingStep(
          title: 'Brown the Mushrooms',
          body: 'Sear sliced mushrooms in olive oil until golden and crisp.',
        ),
        CookingStep(
          title: 'Cook Chicken & Garlic',
          body: 'Add diced chicken and garlic, cooking until tender and fragrant.',
        ),
      ],
    );
  }
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('GeminiRecipeService parses structured Gemini JSON response', () async {
    final mockClient = MockClient((request) async {
      expect(request.url.host, 'generativelanguage.googleapis.com');
      return http.Response(
        jsonEncode({
          'candidates': [
            {
              'content': {
                'parts': [
                  {
                    'text': jsonEncode({
                      'title': 'Lemon Garlic Butter Salmon',
                      'shortTitle': 'Lemon Garlic Salmon',
                      'cookTime': '18 min',
                      'servings': '2 Servings',
                      'calories': '510 kcal',
                      'ingredients': [
                        '2 Salmon Fillets',
                        '3 cloves Garlic, minced',
                        '1 Lemon, juiced',
                      ],
                      'steps': [
                        {
                          'title': 'Sear Salmon',
                          'body': 'Cook salmon skin-side down for 4 minutes.',
                        },
                        {
                          'title': 'Finish with Lemon',
                          'body': 'Spoon garlic lemon sauce over the fillets.',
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
      ingredients: const ['Salmon', 'Garlic', 'Lemon'],
      timePreference: CookTimePreference.under20,
    );

    expect(recipe.title, 'Lemon Garlic Butter Salmon');
    expect(recipe.cookTime, '18 min');
    expect(recipe.servings, '2 Servings');
    expect(recipe.ingredients.length, 3);
    expect(recipe.steps.length, 2);
  });

  testWidgets('Shows loading state, displays Gemini recipe, and saves to grid',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final completer = Completer<Recipe>();
    final controller = CookSmartController(
      geminiService: _FakeGeminiService(completer: completer),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(CookSmartApp(controller: controller));
    await tester.pumpAndSettle();

    // Navigate to Screen 2: Ingredients
    await tester.tap(find.text('Ingredients'));
    await tester.pumpAndSettle();

    // Add an ingredient
    await tester.enterText(find.byType(TextField).last, 'Mushrooms');
    await tester.tap(find.text('+ Add'));
    await tester.pumpAndSettle();
    expect(find.text('Mushrooms'), findsOneWidget);

    // Scroll to Generate Recipe and tap
    await tester.drag(find.byType(ListView).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate Recipe'));
    await tester.pump();

    // Verify loading state while Gemini API is in flight
    expect(find.text('Generating Recipe...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Complete Gemini response
    completer.complete(
      await _FakeGeminiService().generateRecipe(
        ingredients: const ['Mushrooms'],
        timePreference: CookTimePreference.thirtyMin,
      ),
    );
    await tester.pumpAndSettle();

    // Verify Screen 3: Recipe Result displays AI title, time, servings, ingredients, steps
    expect(
      find.text('Roasted Mushroom & Garlic Herb Skillet'),
      findsOneWidget,
    );
    expect(find.text('22 min'), findsOneWidget);
    expect(find.text('3 Servings'), findsOneWidget);
    expect(find.text('250g Cremini Mushrooms, sliced'), findsOneWidget);
    expect(find.text('Brown the Mushrooms'), findsOneWidget);

    // Save the AI-generated recipe
    final saveBtn = find.text('Save Recipe');
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();
    expect(find.text('Saved to Cookbook'), findsOneWidget);

    // Verify in Screen 4: Saved Recipes Grid
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('6 recipes'), findsOneWidget);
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
    await tester.drag(find.byType(ListView).first, const Offset(0, -400));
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
