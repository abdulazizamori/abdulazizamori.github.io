import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Features/Portfolio/Screens/desktop_portfolio_screen.dart';
import 'package:personal_portfolio/Features/Portfolio/Screens/mobile_portfolio_screen.dart';

class Portfolio extends StatelessWidget {
  /// {@macro portfolio}
  const Portfolio({
    super.key,
    required this.navigationShell, // ignore: unused_element
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width > 1200) {
      return DesktopPortfolioScreen(
        navigationShell: navigationShell,
      );
    } else {
      return MobilePortfolioScreen(
        navigationShell: navigationShell,
      );
    }
  }
}
