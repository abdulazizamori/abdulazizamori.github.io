import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/contacts_widget_desktop.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/contacts_widget_mobile.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/main_portfolio_widget.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/navigation_bar.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';

class DesktopPortfolioScreen extends StatelessWidget {
  /// {@macro portfolio_screen}
  const DesktopPortfolioScreen(
      {super.key, // ignore: unused_element
      required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.kBackgroundBlack,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Center(
              heightFactor: 1.1,
              child: Container(
                padding: EdgeInsets.all(20),
                width: MediaQuery.sizeOf(context).width * 0.8,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 30,
                  children: [
                    ContactsDesktopWidget(),
                    Expanded(
                        child: MainPortfolioWidget(
                      navigationShell: navigationShell,
                    ))
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
