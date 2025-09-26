import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit/media_kit.dart';
import 'package:personal_portfolio/Utils/Routes/app_router.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Make sure to add the required packages to pubspec.yaml:
  // * https://github.com/media-kit/media-kit#installation
  // * https://pub.dev/packages/media_kit#installation

  MediaKit.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1920, 900),
      child: MaterialApp.router(
        title: 'Personal Portfolio',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primaryColor: AppColors.kPrimaryYellow),
        routerConfig: AppRouter.configRoutes(),
      ),
    );
  }
}
