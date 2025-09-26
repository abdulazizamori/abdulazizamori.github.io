import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Features/About/Screen/about_me_screen.dart';
import 'package:personal_portfolio/Features/Contact%20Me/Screens/contact_me_screen.dart';
import 'package:personal_portfolio/Features/Portfolio/Screens/desktop_portfolio_screen.dart';
import 'package:personal_portfolio/Features/Portfolio/Screens/portfolio.dart';
import 'package:personal_portfolio/Features/Projects/Screens/Projects_screen.dart';
import 'package:personal_portfolio/Features/Projects/Screens/project_details_screen.dart';
import 'package:personal_portfolio/Features/Resume/Screens/resume_screen.dart';
import 'package:personal_portfolio/Utils/Routes/routes.dart';

class AppRouter {
  static GoRouter configRoutes() {
    return GoRouter(initialLocation: Routes.about, routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => Portfolio(
          navigationShell: navigationShell,
        ),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <GoRoute>[
              GoRoute(
                path: Routes.about,
                builder: (context, state) => AboutMeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <GoRoute>[
              GoRoute(
                path: Routes.resume,
                builder: (context, state) => ResumeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            initialLocation: Routes.projects,
            routes: <GoRoute>[
              GoRoute(
                path: Routes.projects,
                builder: (context, state) => ProjectsScreen(),
              ),
              GoRoute(
                path: '${Routes.projectsDetails}/:id',
                builder: (context, state) => ProjectDetailsScreen(
                  projectId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <GoRoute>[
              GoRoute(
                path: Routes.contact,
                pageBuilder: (context, state) => MaterialPage(
                  child: ContactMeScreen(),
                ),
                builder: (context, state) => ContactMeScreen(),
              ),
            ],
          )
        ],
      )
    ]);
  }
}
