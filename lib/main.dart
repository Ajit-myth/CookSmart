import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/ingredients_screen.dart';
import 'screens/recipe_screen.dart';
import 'screens/saved_screen.dart';
import 'state/cooksmart_controller.dart';
import 'theme/cooksmart_theme.dart';
import 'widgets/cooksmart_bottom_nav.dart';
import 'widgets/mobile_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const CookSmartApp());
}

class CookSmartApp extends StatefulWidget {
  const CookSmartApp({
    super.key,
    this.controller,
  });

  final CookSmartController? controller;

  @override
  State<CookSmartApp> createState() => _CookSmartAppState();
}

class _CookSmartAppState extends State<CookSmartApp> {
  late final CookSmartController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? CookSmartController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CookSmart',
      debugShowCheckedModeBanner: false,
      theme: buildCookSmartTheme(),
      home: MobileFrame(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            return Scaffold(
              backgroundColor: CookSmartColors.surface,
              body: IndexedStack(
                index: _controller.currentTab.index,
                children: [
                  HomeScreen(controller: _controller),
                  IngredientsScreen(controller: _controller),
                  RecipeScreen(controller: _controller),
                  SavedScreen(controller: _controller),
                ],
              ),
              bottomNavigationBar: CookSmartBottomNav(
                currentTab: _controller.currentTab,
                onSelectTab: _controller.selectTab,
              ),
            );
          },
        ),
      ),
    );
  }
}
