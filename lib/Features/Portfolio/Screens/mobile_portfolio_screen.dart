import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/contacts_widget_mobile.dart';
import 'package:personal_portfolio/Features/Portfolio/Widgets/navigation_bar.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';

class MobilePortfolioScreen extends StatelessWidget {
  /// {@macro portfolio_screen}
  const MobilePortfolioScreen(
      {super.key, // ignore: unused_element
      required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: AppColors.kBackgroundBlack,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            heightFactor: 1.03,
            child: Container(
                padding: EdgeInsets.all(20),
                width: MediaQuery.sizeOf(context).width,
                child: Column(
                  children: [
                    ContactsWidgetMobile(),
                    SizedBox(height: 30),
                    navigationShell
                  ],
                )),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(10), // Adjust padding if needed
        decoration: BoxDecoration(
            color: AppColors.kLightCardBlack,
            borderRadius: BorderRadiusDirectional.only(
              topStart: Radius.circular(20),
              topEnd: Radius.circular(20),
            ),
            border: Border.all(
              color: AppColors.kLightCardBlack,
            )),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          BuildNavigationItem(
            title: 'About',
            navigationShell: navigationShell,
            index: 0,
          ),
          BuildNavigationItem(
            title: 'Resume',
            navigationShell: navigationShell,
            index: 1,
          ),
          BuildNavigationItem(
            title: 'Projects',
            navigationShell: navigationShell,
            index: 2,
          ),
          BuildNavigationItem(
            title: 'Contact',
            navigationShell: navigationShell,
            index: 3,
          ),
        ]),
      ));
}
