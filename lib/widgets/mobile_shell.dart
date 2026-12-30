import 'package:material_ui/material_ui.dart';

import '../theme/cooksmart_theme.dart';

/// Centers the app in a clean 430px mobile frame on wide desktop/web viewports
/// while staying full-bleed on phone screens.
class MobileFrame extends StatelessWidget {
  const MobileFrame({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 500;
        if (!isWide) return child;

        return ColoredBox(
          color: CookSmartColors.desktopBackdrop,
          child: Center(
            child: Container(
              width: 412,
              height: constraints.maxHeight > 880 ? 860 : constraints.maxHeight,
              decoration: BoxDecoration(
                color: CookSmartColors.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: CookSmartColors.outline, width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xAA000000),
                    blurRadius: 48,
                    offset: Offset(0, 20),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
