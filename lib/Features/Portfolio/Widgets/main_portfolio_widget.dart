import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/navigation_bar.dart';

class MainPortfolioWidget extends StatelessWidget {
  /// {@macro main_portfolio_widget}
  const MainPortfolioWidget({
    super.key, // ignore: unused_element
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          navigationShell,
          if (MediaQuery.sizeOf(context).width > 1200)
            CustomNavigationBar(navigationShell: navigationShell),
        ],
      );
}
