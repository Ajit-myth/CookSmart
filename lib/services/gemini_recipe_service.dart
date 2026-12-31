import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../data/seed_recipes.dart';
import '../models/recipe.dart';

class GeminiRecipeException implements Exception {
  const GeminiRecipeException(this.userMessage);

  final String userMessage;

  @override
  String toString() => userMessage;
}

class GeminiRecipeService {
  GeminiRecipeService({
    String? apiKey,
    http.Client? client,
  })  : _apiKey = apiKey ?? _defaultApiKey,
        _client = client ?? http.Client();

  static const String _defaultApiKey =
      String.fromEnvironment('GEMINI_API_KEY');
  static const String _model = 'gemini-3.5-flash-lite';

  final String _apiKey;
  final http.Client _client;

  Future<Recipe> generateRecipe({
    required List<String> ingredients,
    required CookTimePreference timePreference,
    List<String> masalas = kDefaultIndianMasalas,
  }) async {
    if (_apiKey.trim().isEmpty) {
      throw const GeminiRecipeException(
        'Gemini API key is not configured. Run or build with --dart-define=GEMINI_API_KEY=YOUR_KEY.',
      );
    }

    if (ingredients.isEmpty) {
      throw const GeminiRecipeException(
        'Add at least one ingredient so CookSmart AI knows what to cook with.',
      );
    }

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
    );

    final timeConstraint = switch (timePreference) {
      CookTimePreference.under20 => 'under 20 minutes total',
      CookTimePreference.thirtyMin => 'around 25 to 30 minutes total',
      CookTimePreference.any => 'any reasonable home-cooking duration',
    };

    final masalaList = masalas.isNotEmpty
        ? masalas.join(', ')
        : kDefaultIndianMasalas.join(', ');

    final prompt = '''
You are an expert Indian home-cooking chef for the mobile app CookSmart.
By default, ALWAYS create ONE authentic, delicious, restaurant-quality Indian recipe (such as a sabzi, curry, masala, dal, tawa fry, pulao, biryani, bharta, or paratha dish) using these main ingredients: ${ingredients.join(', ')}.
Assume the user's Indian kitchen masala dabba is available by default with these masalas: $masalaList, plus everyday Indian kitchen basics (salt, cooking oil or ghee, water).
Select the masalas from their masala dabba that best complement the dish, use authentic Indian techniques (like tadka/tempering or bhuna), and keep total cooking time $timeConstraint.
Make the recipe unique, practical, and appetizing.

Return strict JSON matching the schema with:
- "title": full enticing Indian recipe name (e.g. "Dhaba-Style Kadhai Paneer Masala")
- "shortTitle": concise 3-4 word card title
- "cookTime": concise duration string (e.g. "25 min")
- "servings": concise servings string (e.g. "3 Servings")
- "calories": realistic per-serving estimate (e.g. "420 kcal")
- "ingredients": array of 6 to 10 strings, EACH including exact quantity and preparation (including the masalas used, e.g. "1/2 tsp Haldi (Turmeric Powder)")
- "steps": array of 4 to 6 objects, each with "title" (3-5 words) and "body" (clear 1-2 sentence cooking instruction)
''';

    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.9,
        'responseMimeType': 'application/json',
        'responseSchema': {
          'type': 'OBJECT',
          'properties': {
            'title': {'type': 'STRING'},
            'shortTitle': {'type': 'STRING'},
            'cookTime': {'type': 'STRING'},
            'servings': {'type': 'STRING'},
            'calories': {'type': 'STRING'},
            'ingredients': {
              'type': 'ARRAY',
              'items': {'type': 'STRING'},
            },
            'steps': {
              'type': 'ARRAY',
              'items': {
                'type': 'OBJECT',
                'properties': {
                  'title': {'type': 'STRING'},
                  'body': {'type': 'STRING'},
                },
                'required': ['title', 'body'],
              },
            },
          },
          'required': [
            'title',
            'shortTitle',
            'cookTime',
            'servings',
            'calories',
            'ingredients',
            'steps',
          ],
        },
      },
    });

    http.Response response;
    try {
      response = await _client
          .post(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: body,
          )
          .timeout(const Duration(seconds: 30));
    } on TimeoutException {
      throw const GeminiRecipeException(
        'That took a little too long. Please check your connection and try generating again.',
      );
    } catch (_) {
      throw const GeminiRecipeException(
        "Couldn't reach Gemini AI right now. Check your internet connection and try again.",
      );
    }

    if (response.statusCode == 429) {
      throw const GeminiRecipeException(
        'Gemini AI is busy right now. Wait a few seconds and try again.',
      );
    }

    if (response.statusCode != 200) {
      throw const GeminiRecipeException(
        "We couldn't generate a recipe right now. Please try again in a moment.",
      );
    }

    try {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        throw const FormatException('Missing candidates');
      }

      final firstCandidate = candidates.first as Map<String, dynamic>;
      final content = firstCandidate['content'] as Map<String, dynamic>?;
      final parts = content?['parts'] as List<dynamic>?;
      if (parts == null || parts.isEmpty) {
        throw const FormatException('Missing response parts');
      }

      final rawText = (parts.first as Map<String, dynamic>)['text'] as String?;
      if (rawText == null || rawText.trim().isEmpty) {
        throw const FormatException('Empty response text');
      }

      final cleaned = _stripCodeFences(rawText);
      final recipeJson = jsonDecode(cleaned) as Map<String, dynamic>;

      final title = (recipeJson['title'] as String? ?? '').trim();
      final shortTitle = (recipeJson['shortTitle'] as String? ?? '').trim();
      final cookTime = (recipeJson['cookTime'] as String? ?? '25 min').trim();
      final servings =
          (recipeJson['servings'] as String? ?? '2 Servings').trim();
      final calories = (recipeJson['calories'] as String? ?? '460 kcal').trim();

      final rawIngredients = (recipeJson['ingredients'] as List<dynamic>? ?? [])
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();

      final rawSteps = (recipeJson['steps'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(
            (s) => CookingStep(
              title: (s['title'] as String? ?? 'Cook & Combine').trim(),
              body: (s['body'] as String? ?? '').trim(),
            ),
          )
          .where((s) => s.body.isNotEmpty)
          .toList();

      if (title.isEmpty || rawIngredients.isEmpty || rawSteps.isEmpty) {
        throw const FormatException('Incomplete recipe payload');
      }

      return Recipe(
        id: 'gemini-${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        shortTitle: shortTitle.isNotEmpty ? shortTitle : title,
        badge: 'Gemini AI • Indian Kitchen',
        categoryChip: 'Indian',
        imageAsset: _selectImageAsset(title, ingredients),
        cookTime: cookTime,
        servings: servings,
        calories: calories,
        rating: '4.9',
        homeCategories: const ['All', 'Indian', 'Quick Meals'],
        savedTags: const ['All Saved', 'Indian', 'Quick', 'AI Crafted'],
        ingredients: rawIngredients,
        steps: rawSteps,
      );
    } on GeminiRecipeException {
      rethrow;
    } catch (_) {
      throw const GeminiRecipeException(
        'Received an unexpected recipe format from Gemini AI. Tap Generate Recipe to try again.',
      );
    }
  }

  String _stripCodeFences(String raw) {
    final trimmed = raw.trim();
    if (!trimmed.startsWith('```')) return trimmed;
    final lines = trimmed.split('\n');
    if (lines.length >= 2 && lines.last.trim().startsWith('```')) {
      return lines.sublist(1, lines.length - 1).join('\n').trim();
    }
    return trimmed;
  }

  String _selectImageAsset(String title, List<String> ingredients) {
    final combined =
        '${title.toLowerCase()} ${ingredients.join(' ').toLowerCase()}';
    if (combined.contains('biryani') ||
        combined.contains('pulao') ||
        combined.contains('rice') ||
        combined.contains('tehri')) {
      return 'assets/images/chicken_dum_biryani.jpg';
    }
    if (combined.contains('dal') ||
        combined.contains('lentil') ||
        combined.contains('tadka') ||
        combined.contains('sambar') ||
        combined.contains('khichdi') ||
        combined.contains('chana') ||
        combined.contains('rajma')) {
      return 'assets/images/garlic_dal_tadka.jpg';
    }
    if (combined.contains('ramen') || combined.contains('noodle')) {
      return 'assets/images/ramen_hero.jpg';
    }
    if (combined.contains('pasta') ||
        combined.contains('spaghetti') ||
        combined.contains('penne') ||
        combined.contains('parmesan')) {
      return 'assets/images/tuscan_pasta.jpg';
    }
    if (combined.contains('salmon') ||
        combined.contains('fish') ||
        combined.contains('shrimp') ||
        combined.contains('prawn')) {
      return 'assets/images/honey_soy_salmon.jpg';
    }
    return 'assets/images/paneer_butter_masala.jpg';
  }
}
