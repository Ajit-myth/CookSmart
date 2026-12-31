import '../models/recipe.dart';

const List<String> kHomeCategories = [
  'All',
  'Indian',
  'Quick Meals',
  'Italian',
  'Asian',
  'Healthy',
  'Desserts',
  'Breakfast',
];

const List<String> kSavedFilters = [
  'All Saved',
  'Indian',
  'Quick',
  'AI Crafted',
  'High Protein',
  'Comfort',
];

const List<String> kStarterIngredients = [
  'Paneer',
  'Onion',
  'Tomato',
  'Ginger-Garlic Paste',
];

const List<String> kDefaultIndianMasalas = [
  'Haldi (Turmeric)',
  'Red Chilli Powder',
  'Dhania Powder',
  'Jeera (Cumin)',
  'Garam Masala',
  'Mustard Seeds',
  'Hing (Asafoetida)',
];

const List<String> kPantryStaples = [
  'Ghee',
  'Curry Leaves',
  'Green Chilli',
  'Coriander Leaves',
  'Kasuri Methi',
  'Basmati Rice',
  'Curd (Yogurt)',
  'Lemon',
  'Garlic',
  'Spinach (Palak)',
];

const List<Recipe> kSeedRecipes = [
  Recipe(
    id: 'paneer-butter-masala',
    title: 'Paneer Butter Masala',
    shortTitle: 'Paneer Butter Masala',
    badge: "Chef's Pick • Indian",
    categoryChip: 'Indian',
    imageAsset: 'assets/images/paneer_butter_masala.jpg',
    cookTime: '25 min',
    servings: '3 Servings',
    calories: '480 kcal',
    rating: '4.9',
    homeCategories: ['All', 'Indian', 'Quick Meals'],
    savedTags: ['All Saved', 'Indian', 'Quick', 'Comfort'],
    isHeroFeatured: true,
    ingredients: [
      '250g Fresh Paneer, cubed',
      '4 ripe Tomatoes, roughly chopped',
      '2 medium Onions, sliced',
      '12 Cashews, soaked in warm water',
      '1 tbsp Ginger-Garlic Paste',
      '2 tbsp Butter & 1 tbsp Oil',
      '1 tsp Kashmiri Red Chilli Powder & 1/2 tsp Haldi',
      '1 tsp Dhania Powder & 1/2 tsp Garam Masala',
      '1 tsp Kasuri Methi, crushed & Salt to taste',
    ],
    steps: [
      CookingStep(
        title: 'Sauté the Makhani Base',
        body:
            'Heat 1 tbsp butter in a kadhai, sauté onions, ginger-garlic paste, chopped tomatoes, and soaked cashews with a pinch of salt for 8 minutes until soft.',
      ),
      CookingStep(
        title: 'Blend Silky Smooth',
        body:
            'Cool the cooked tomato-onion-cashew mixture slightly and blend into a velvety smooth puree, adding a splash of water if needed.',
      ),
      CookingStep(
        title: 'Bhuna the Indian Masalas',
        body:
            'Melt remaining butter in the same kadhai on low heat. Bloom Kashmiri red chilli powder, haldi, and dhania powder for 20 seconds so the color turns rich red.',
      ),
      CookingStep(
        title: 'Simmer the Gravy',
        body:
            'Pour in the blended puree and simmer for 6 minutes until glossy and fragrant. Adjust consistency with 1/2 cup warm water.',
      ),
      CookingStep(
        title: 'Fold Paneer & Kasuri Methi',
        body:
            'Gently fold in paneer cubes, garam masala, and crushed kasuri methi. Simmer 3 minutes, finish with fresh coriander, and serve hot with naan or jeera rice.',
      ),
    ],
  ),
  Recipe(
    id: 'chicken-dum-biryani',
    title: 'Hyderabadi Chicken Dum Biryani',
    shortTitle: 'Chicken Dum Biryani',
    badge: 'Indian Classic • Dum Style',
    categoryChip: 'Indian',
    imageAsset: 'assets/images/chicken_dum_biryani.jpg',
    cookTime: '40 min',
    servings: '4 Servings',
    calories: '590 kcal',
    rating: '4.9',
    homeCategories: ['All', 'Indian'],
    savedTags: ['All Saved', 'Indian', 'High Protein', 'Comfort'],
    ingredients: [
      '500g Bone-in Chicken, medium pieces',
      '2 cups Aged Basmati Rice, soaked 30 min',
      '3/4 cup Thick Curd (Yogurt)',
      '2 large Onions, thinly sliced & fried golden (Birista)',
      '1.5 tbsp Ginger-Garlic Paste & 2 Green Chillies',
      '1 tsp Red Chilli Powder, 1/2 tsp Haldi & 1.5 tsp Biryani/Garam Masala',
      'Whole spices: Bay leaf, 4 Cloves, 3 Green Cardamom, 1 Cinnamon stick',
      'Pinch of Saffron soaked in 3 tbsp warm milk',
      'Handful of Fresh Mint & Coriander Leaves, 2 tbsp Ghee',
    ],
    steps: [
      CookingStep(
        title: 'Marinate the Spiced Chicken',
        body:
            'Coat chicken with curd, ginger-garlic paste, haldi, red chilli powder, garam masala, half the fried onions, mint, coriander, and salt. Rest 20 minutes.',
      ),
      CookingStep(
        title: 'Parboil Fragrant Basmati Rice',
        body:
            'Boil soaked basmati rice with salted water, bay leaf, cardamom, cloves, and cinnamon until 70% cooked (grains firm in the center), then drain.',
      ),
      CookingStep(
        title: 'Sear the Chicken Layer',
        body:
            'Heat ghee in a heavy handi and cook the marinated chicken over medium-high heat for 8 minutes until aromatic and half-cooked.',
      ),
      CookingStep(
        title: 'Layer Rice, Birista & Saffron',
        body:
            'Spread parboiled rice evenly over the chicken. Top with remaining crispy birista, fresh mint, saffron milk, and a drizzle of melted ghee.',
      ),
      CookingStep(
        title: 'Seal & Dum Cook',
        body:
            'Cover tightly with a lid and cook on lowest flame for 18 minutes. Rest 5 minutes, fluff gently from the side, and serve with cool raita.',
      ),
    ],
  ),
  Recipe(
    id: 'garlic-dal-tadka',
    title: 'Smoky Garlic Dal Tadka',
    shortTitle: 'Smoky Garlic Dal Tadka',
    badge: 'Indian Comfort • 20 min',
    categoryChip: 'Indian',
    imageAsset: 'assets/images/garlic_dal_tadka.jpg',
    cookTime: '20 min',
    servings: '3 Servings',
    calories: '340 kcal',
    rating: '4.8',
    homeCategories: ['All', 'Indian', 'Quick Meals', 'Healthy'],
    savedTags: ['All Saved', 'Indian', 'Quick', 'Comfort'],
    ingredients: [
      '1 cup Toor Dal (Yellow Pigeon Peas), rinsed',
      '1 medium Onion & 1 ripe Tomato, finely chopped',
      '6 cloves Garlic, thinly sliced & 1 Green Chilli, slit',
      '2 tbsp Desi Ghee',
      '1 tsp Jeera (Cumin Seeds) & 1/4 tsp Hing (Asafoetida)',
      '1/2 tsp Haldi & 1 tsp Kashmiri Red Chilli Powder',
      '2 Whole Dried Red Chillies & 1/2 tsp Garam Masala',
      'Fresh Coriander Leaves & Salt to taste',
    ],
    steps: [
      CookingStep(
        title: 'Pressure Cook the Dal',
        body:
            'Combine rinsed toor dal, 3 cups water, haldi, and salt in a pressure cooker. Cook for 3 whistles until soft, then whisk lightly until creamy.',
      ),
      CookingStep(
        title: 'Build the Onion-Tomato Masala',
        body:
            'Heat 1 tbsp ghee in a pan, crackle half the jeera, and sauté chopped onions until golden. Stir in tomatoes and cook until soft and jammy.',
      ),
      CookingStep(
        title: 'Simmer Dal Together',
        body:
            'Pour the cooked dal into the masala pan with 1/2 cup warm water and garam masala. Simmer gently for 4 minutes to marry the flavors.',
      ),
      CookingStep(
        title: 'Sizzle the Lasooni Tadka',
        body:
            'In a small tadka pan, heat remaining ghee. Crackle remaining jeera, hing, dried red chillies, green chilli, and sliced garlic until golden brown. Turn off heat and stir in red chilli powder.',
      ),
      CookingStep(
        title: 'Temper & Serve Hot',
        body:
            'Pour the sizzling smoky garlic tadka directly over the simmering dal, garnish with fresh coriander leaves, and serve with steamed basmati rice or phulkas.',
      ),
    ],
  ),
  Recipe(
    id: 'skillet-chicken',
    title: 'Garlic Basil Skillet Chicken with Blistered Tomatoes',
    shortTitle: 'Garlic Basil Skillet Chicken',
    badge: 'AI Crafted • Pantry Match',
    categoryChip: 'AI Crafted',
    imageAsset: 'assets/images/skillet_chicken_hero.jpg',
    cookTime: '25 min',
    servings: '2 Servings',
    calories: '460 kcal',
    rating: '4.9',
    homeCategories: ['All', 'Quick Meals', 'Healthy'],
    savedTags: ['All Saved', 'Quick', 'AI Crafted', 'High Protein'],
    ingredients: [
      '2 Chicken Breasts, sliced',
      '4 cloves Garlic, minced',
      '1 cup Cherry Tomatoes, halved',
      '1/2 cup Fresh Basil leaves',
      '2 tbsp Extra-Virgin Olive Oil',
      '1 tsp Red Chili Flakes',
      'Salt & Cracked Black Pepper',
    ],
    steps: [
      CookingStep(
        title: 'Season & Sear the Chicken',
        body:
            'Pat the sliced chicken breasts dry and season evenly with salt and cracked black pepper. Heat olive oil in a large skillet over medium-high heat, then sear chicken for 4 to 5 minutes until golden brown.',
      ),
      CookingStep(
        title: 'Bloom Garlic & Chili Flakes',
        body:
            'Reduce heat to medium and push the chicken to one side. Add minced garlic and red chili flakes, stirring continuously for 45 seconds until fragrant without browning.',
      ),
      CookingStep(
        title: 'Blister the Cherry Tomatoes',
        body:
            'Toss in the halved cherry tomatoes with a pinch of salt. Cook for 4 minutes, gently pressing a few tomatoes with a wooden spoon so their juices release into a rich pan sauce.',
      ),
      CookingStep(
        title: 'Simmer & Glaze Together',
        body:
            'Fold the seared chicken back through the tomato-garlic sauce and simmer for 2 minutes until the chicken is cooked through and coated in glossy pan juices.',
      ),
      CookingStep(
        title: 'Finish with Fresh Basil',
        body:
            'Remove from heat and scatter torn fresh basil leaves over the skillet. Serve immediately straight from the pan while hot.',
      ),
    ],
  ),
  Recipe(
    id: 'ramen',
    title: 'Spicy Garlic Chili Ramen',
    shortTitle: 'Spicy Garlic Chili Ramen',
    badge: 'Asian Favorite',
    categoryChip: 'Asian',
    imageAsset: 'assets/images/ramen_hero.jpg',
    cookTime: '20 min',
    servings: '2 Servings',
    calories: '520 kcal',
    rating: '4.9',
    homeCategories: ['All', 'Asian', 'Quick Meals'],
    savedTags: ['All Saved', 'Quick', 'Comfort'],
    ingredients: [
      '2 packs Fresh Ramen Noodles',
      '4 cloves Garlic, finely sliced',
      '2 tbsp Chili Crisp or Chili Oil',
      '4 cups Rich Chicken or Veggie Broth',
      '2 Soft-Boiled Eggs, halved',
      '2 Scallions, thinly sliced',
      '1 tbsp Soy Sauce & 1 tsp Sesame Oil',
    ],
    steps: [
      CookingStep(
        title: 'Crisp the Aromatic Garlic',
        body:
            'Warm sesame oil and chili oil over medium heat in a pot. Gently sizzle sliced garlic and white scallion bottoms for 90 seconds until fragrant and golden.',
      ),
      CookingStep(
        title: 'Simmer the Chili Broth',
        body:
            'Pour in the broth and soy sauce, scraping up any savory bits. Bring to a steady simmer for 6 minutes to infuse the spicy garlic aroma.',
      ),
      CookingStep(
        title: 'Cook Ramen Noodles',
        body:
            'Drop noodles into boiling water for 2 to 3 minutes until springy and al dente, then drain well.',
      ),
      CookingStep(
        title: 'Assemble the Bowls',
        body:
            'Divide noodles into two warmed bowls and ladle the steaming red chili broth generously over top.',
      ),
      CookingStep(
        title: 'Garnish & Serve',
        body:
            'Top each bowl with jammy soft-boiled egg halves, green scallions, and an extra drizzle of chili crisp.',
      ),
    ],
  ),
  Recipe(
    id: 'tuscan-pasta',
    title: 'Tuscan Roasted Tomato Pasta',
    shortTitle: 'Tuscan Roasted Tomato Pasta',
    badge: 'Italian Favorite',
    categoryChip: 'Italian',
    imageAsset: 'assets/images/tuscan_pasta.jpg',
    cookTime: '25 min',
    servings: '2 Servings',
    calories: '540 kcal',
    rating: '4.8',
    homeCategories: ['All', 'Italian'],
    savedTags: ['All Saved', 'Comfort'],
    ingredients: [
      '220g Rigatoni or Penne Pasta',
      '2 cups Vine Cherry Tomatoes',
      '4 cloves Garlic, smashed',
      '1/3 cup Heavy Cream or Pasta Water',
      '1/2 cup Freshly Grated Parmesan',
      '1/2 cup Fresh Basil, torn',
      '2 tbsp Extra-Virgin Olive Oil',
    ],
    steps: [
      CookingStep(
        title: 'Roast Tomatoes & Garlic',
        body:
            'Sauté cherry tomatoes and smashed garlic in olive oil over medium-high heat with a pinch of salt until burst and jammy, about 8 minutes.',
      ),
      CookingStep(
        title: 'Boil Salted Pasta Water',
        body:
            'Cook pasta in well-salted boiling water until 1 minute shy of al dente, reserving 1/2 cup of starchy pasta water before draining.',
      ),
      CookingStep(
        title: 'Create the Velvety Sauce',
        body:
            'Crush half the blistered tomatoes with the back of a spoon, lower heat, and swirl in cream and a splash of pasta water.',
      ),
      CookingStep(
        title: 'Emulsify with Parmesan',
        body:
            'Toss drained pasta directly into the skillet with grated Parmesan, stirring vigorously so the glossy sauce clings to every ridge.',
      ),
      CookingStep(
        title: 'Finish with Fresh Basil',
        body:
            'Fold in torn basil leaves, crack fresh black pepper on top, and plate immediately.',
      ),
    ],
  ),
  Recipe(
    id: 'honey-soy-salmon',
    title: 'Seared Honey Soy Salmon',
    shortTitle: 'Seared Honey Soy Salmon',
    badge: 'Quick Meals • 18 min',
    categoryChip: 'Quick Meals',
    imageAsset: 'assets/images/honey_soy_salmon.jpg',
    cookTime: '18 min',
    servings: '2 Servings',
    calories: '490 kcal',
    rating: '4.9',
    homeCategories: ['All', 'Asian', 'Quick Meals', 'Healthy'],
    savedTags: ['All Saved', 'Quick', 'High Protein'],
    ingredients: [
      '2 Salmon Fillets, skin-on',
      '2 tbsp Soy Sauce',
      '2 tbsp Wildflower Honey',
      '2 cloves Garlic, grated',
      '1 tsp Fresh Ginger, grated',
      '1 tbsp Lime Juice',
      '1 tsp Toasted Sesame Seeds',
    ],
    steps: [
      CookingStep(
        title: 'Whisk the Honey-Soy Glaze',
        body:
            'Combine soy sauce, honey, grated garlic, ginger, and lime juice in a small bowl until smooth.',
      ),
      CookingStep(
        title: 'Crisp the Salmon Skin',
        body:
            'Pat salmon dry and sear skin-side down in a hot lightly oiled skillet for 4 minutes, pressing gently so the skin turns shatteringly crisp.',
      ),
      CookingStep(
        title: 'Flip & Glaze',
        body:
            'Flip fillets and pour the honey-soy glaze around the salmon. Let it bubble and reduce for 2 minutes into a glossy lacquer.',
      ),
      CookingStep(
        title: 'Baste Generously',
        body:
            'Tilt the skillet and spoon the bubbling warm amber glaze repeatedly over the top of each fillet until cooked to tender medium.',
      ),
      CookingStep(
        title: 'Garnish & Plate',
        body:
            'Transfer to warm plates, drizzle remaining pan glaze, and scatter toasted sesame seeds over the top.',
      ),
    ],
  ),
  Recipe(
    id: 'chipotle-chicken-bowl',
    title: 'Smoky Chipotle Chicken Bowl',
    shortTitle: 'Smoky Chipotle Chicken Bowl',
    badge: 'High Protein • Balanced',
    categoryChip: 'Healthy',
    imageAsset: 'assets/images/chipotle_chicken_bowl.jpg',
    cookTime: '25 min',
    servings: '2 Servings',
    calories: '560 kcal',
    rating: '4.7',
    homeCategories: ['All', 'Healthy', 'Quick Meals'],
    savedTags: ['All Saved', 'AI Crafted', 'High Protein'],
    ingredients: [
      '2 Chicken Thighs, boneless',
      '2 tbsp Chipotle Peppers in Adobo, minced',
      '1 cup Cooked Cilantro-Lime Rice',
      '1/2 cup Charred Corn & Black Beans',
      '1 Ripe Avocado, sliced',
      '1 Lime, cut into wedges',
      '1 tsp Smoked Paprika & Cumin',
    ],
    steps: [
      CookingStep(
        title: 'Marinate with Chipotle Adobo',
        body:
            'Coat chicken with minced chipotle peppers, adobo sauce, smoked paprika, cumin, olive oil, and a pinch of salt.',
      ),
      CookingStep(
        title: 'Char-Sear the Chicken',
        body:
            'Cook chicken in a blazing-hot cast-iron skillet for 5 minutes per side until smoky, charred at the edges, and cooked through. Rest 4 minutes before slicing.',
      ),
      CookingStep(
        title: 'Warm the Corn & Beans',
        body:
            'Toss corn kernels and black beans into the hot skillet for 2 minutes to pick up the smoky adobo drippings.',
      ),
      CookingStep(
        title: 'Build the Bowl Base',
        body:
            'Fluff cilantro-lime rice into two dark bowls and arrange warm charred corn, black beans, and sliced avocado alongside.',
      ),
      CookingStep(
        title: 'Top & Squeeze Lime',
        body:
            'Fan sliced chipotle chicken over the bowl, drizzle pan juices, and finish with a bright squeeze of fresh lime.',
      ),
    ],
  ),
];
