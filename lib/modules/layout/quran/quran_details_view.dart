import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app_c18/core/gen/assets.gen.dart';
import 'package:islami_app_c18/core/theme/app_colors.dart';
import 'package:islami_app_c18/model/sura_data.dart';

class QuranDetailsView extends StatefulWidget {
  static const String routeName = '/quran_details_view';

  const QuranDetailsView({super.key});

  @override
  State<QuranDetailsView> createState() => _QuranDetailsViewState();
}

class _QuranDetailsViewState extends State<QuranDetailsView> {
  /// display for sura
  /// Read Data from files
  /// i need suran or file number
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as SuraData;
    final theme = Theme.of(context);

    if (verse.isEmpty) readData(args.id);

    return Scaffold(
      appBar: AppBar(title: Text(args.nameEn)),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Assets.images.imgLeftCorner.image(height: 90, width: 90),
                Text(
                  args.nameAr,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
                Assets.images.imgRightCorner.image(height: 90, width: 90),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              itemCount: verse.length,
              itemBuilder: (context, index) {
                return Text(
                  "{${index + 1}} ${verse[index]}",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.primaryColor,
                    height: 1.7,
                  ),
                );
              },
            ),
          ),
          Assets.images.imgBottomDecoration.image(),
        ],
      ),
    );
  }

  List<String> verse = [];

  // Future<String> vs String
  Future<void> readData(String suraNumber) async {
    String content = await rootBundle.loadString(
      "assets/files/$suraNumber.txt",
    );
    setState(() {
      verse = content.split("\n");
    });
  }
}
