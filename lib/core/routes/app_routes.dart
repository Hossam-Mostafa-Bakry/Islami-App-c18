import 'package:flutter/material.dart';
import 'package:islami_app_c18/modules/layout/home_layout.dart';
import 'package:islami_app_c18/modules/layout/quran/quran_details_view.dart';
import 'package:islami_app_c18/modules/splash/pages/splash_view.dart';

abstract class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    SplashView.routeName: (context) => SplashView(),
    HomeLayout.routeName: (context) => HomeLayout(),
    QuranDetailsView.routeName: (context) => QuranDetailsView(),
  };
}
