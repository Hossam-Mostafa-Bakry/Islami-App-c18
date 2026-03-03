import 'package:flutter/material.dart';
import 'package:islami_app_c18/core/routes/app_routes.dart';
import 'package:islami_app_c18/core/theme/theme_manager.dart';
import 'package:islami_app_c18/modules/layout/home_layout.dart';
import 'package:islami_app_c18/modules/splash/pages/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    /// 1- push
    /// 2- pushReplacement
    /// 3- pushAndRemoveUntil

    return MaterialApp(
      theme: ThemeManager.lightTheme(),
      initialRoute: SplashView.routeName,
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
