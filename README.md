# CookSmart

AI-powered 4-screen mobile recipe companion built with **Flutter** and **Google Gemini AI** (`gemini-3.5-flash-lite`).

## Features
- **Home (`lib/screens/home_screen.dart`)** — Featured recipes showcase, live search bar, food category filter pills, and quick bookmarks.
- **Ingredients (`lib/screens/ingredients_screen.dart`)** — Add/remove pantry ingredients, tap quick staples, choose cook time, and generate unique recipes via **Gemini AI** with loading & friendly error states.
- **Recipe Result (`lib/screens/recipe_screen.dart`)** — Edge-to-edge dish hero photo, AI-generated title, cook time, servings, calories, interactive checkable ingredients list, numbered step-by-step instructions, and **Save Recipe**.
- **Saved Recipes (`lib/screens/saved_screen.dart`)** — 2-column saved recipes grid with collection filters and instant recipe navigation.

## Project Structure
```text
├── android/                  # Android Gradle config, dark splash, INTERNET permission
├── assets/images/            # Bundled high-res recipe photography
├── lib/
│   ├── main.dart             # App entrypoint and 4-tab navigation shell
│   ├── data/seed_recipes.dart
│   ├── models/recipe.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── ingredients_screen.dart
│   │   ├── recipe_screen.dart
│   │   └── saved_screen.dart
│   ├── services/gemini_recipe_service.dart
│   ├── state/cooksmart_controller.dart
│   ├── theme/cooksmart_theme.dart
│   └── widgets/
│       ├── cooksmart_bottom_nav.dart
│       └── mobile_shell.dart
├── test/widget_test.dart     # Navigation, Gemini parsing, loading & error tests
└── pubspec.yaml
```

## Configure Gemini API Key

CookSmart reads your Gemini API key at compile time via `--dart-define=GEMINI_API_KEY=...` so no secrets are committed to Git.

### Run Locally
```bash
flutter pub get
flutter run --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY
```

### Open in Android Studio & Build Android APK

1. Open **Android Studio** → **Open** → select this repository folder.
2. In **Run → Edit Configurations → Additional run args**, add:
   ```text
   --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY
   ```
3. Build an installable Android APK from the terminal:
   ```bash
   flutter build apk --release --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY
   ```
   The compiled APK will be generated at:
   `build/app/outputs/flutter-apk/app-release.apk`

## Free Cloud APK Builds (GitHub Actions)

Every push to `main` runs [`.github/workflows/build-apk.yml`](.github/workflows/build-apk.yml), which analyzes, tests, and builds a release APK — no Android Studio or credit card needed.

1. **One-time setup:** add your key under **Settings → Secrets and variables → Actions → New repository secret** with the name `GEMINI_API_KEY`.
2. **Download the APK:** open the **Actions** tab → latest **Build Android APK** run → download the **CookSmart-apk** artifact (a zip containing the `.apk`).
3. **Publish a downloadable release:** push a version tag and the APK is attached to a GitHub Release automatically:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```
4. **Manual build:** **Actions → Build Android APK → Run workflow**.

> The release APK is signed with the debug key so it installs directly on any Android phone (enable "Install unknown apps"). Use your own keystore before publishing to Google Play.
