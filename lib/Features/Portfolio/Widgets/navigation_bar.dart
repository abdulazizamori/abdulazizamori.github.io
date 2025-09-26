import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

/// {@template navigation_bar}
/// NavigationBar widget.
/// {@endtemplate}
class CustomNavigationBar extends StatelessWidget {
  /// {@macro navigation_bar}
  const CustomNavigationBar({
    super.key,
    required this.navigationShell, // ignore: unused_element
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
   
      return Positioned(
        top: 0,
        right: 0,
        child: Container(
          padding: EdgeInsets.all(10), // Adjust padding if needed
          decoration: BoxDecoration(
              color: AppColors.kLightCardBlack,
              borderRadius: BorderRadiusDirectional.only(
                bottomStart: Radius.circular(20),
                topEnd: Radius.circular(20),
              ),
              border: Border.all(
                color: AppColors.kLightCardBlack,
              )),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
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
        ),
      );
    }
  }

class BuildNavigationItem extends StatefulWidget {
  const BuildNavigationItem(
      {super.key,
      required this.title,
      required this.navigationShell,
      required this.index});

  final String title;
  final StatefulNavigationShell navigationShell;
  final int index;

  @override
  State<StatefulWidget> createState() => _AppBarButtonState();
}

class _AppBarButtonState extends State<BuildNavigationItem> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(() => isHovered = true),
      onExit: (event) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width > 1000 ? 20 : 0,
            vertical: 10),
        child: InkWell(
            onTap: () {
              widget.navigationShell
                  .goBranch(widget.index, initialLocation: true);
            },
            child: Text(widget.title,
                style: AppTextStyles.regular18(context,
                        color: isHovered ||
                                widget.index ==
                                    widget.navigationShell.currentIndex
                            ? AppColors.kPrimaryYellow
                            : Colors.white)
                    .copyWith(
                        fontSize: getResponsiveFontSize(
                  context,
                  fontSize: isHovered ? 23 : 20,
                )))),
      ),
    );
  }
}
