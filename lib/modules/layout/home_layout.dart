import 'package:flutter/material.dart';
import 'package:islami_app_c18/core/gen/assets.gen.dart';
import 'package:islami_app_c18/modules/layout/hadith/hadith_view.dart';
import 'package:islami_app_c18/modules/layout/quran/quran_view.dart';
import 'package:islami_app_c18/modules/layout/radio/radio_view.dart';
import 'package:islami_app_c18/modules/layout/tasbeh/tasbih_view.dart';
import 'package:islami_app_c18/modules/layout/time/time_view.dart';


/// 1- un-versioned
/// 2- versioned
///
class HomeLayout extends StatefulWidget {
  static const String routeName = "/layout";

  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _selectedIndex = 0;

  List<Widget> screens = [
    QuranView(),
    HadithView(),
    TasbihView(),
    RadioView(),
    TimeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.quranIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Assets.icons.quranIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.hadethIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Assets.icons.hadethIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.sebhaIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Assets.icons.sebhaIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Tasbih",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.radioIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Assets.icons.radioIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.timeIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Assets.icons.timeIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
