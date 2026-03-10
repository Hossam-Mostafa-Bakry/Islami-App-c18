import 'package:flutter/material.dart';
import 'package:islami_app_c18/core/gen/assets.gen.dart';
import 'package:islami_app_c18/core/theme/app_colors.dart';
import 'package:islami_app_c18/modules/layout/quran/widgets/most_recently_widget.dart';
import 'package:islami_app_c18/modules/layout/quran/widgets/sura_list_view.dart';

class QuranView extends StatelessWidget {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Assets.images.quranBackground.image(
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SafeArea(
          child: SingleChildScrollView(
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Assets.images.imgHeader.image(
                    width: MediaQuery.of(context).size.width * 0.7,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.scaffoldBackgroundColor.withValues(
                        alpha: 0.7,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      hintText: "Sura Name",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.titleTextColor,
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Assets.icons.quranIcn.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                MostRecentlyWidget(),
                SuraListView(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
