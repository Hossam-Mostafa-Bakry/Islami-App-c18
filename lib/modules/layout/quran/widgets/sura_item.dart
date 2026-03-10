import 'package:flutter/material.dart';
import 'package:islami_app_c18/core/gen/assets.gen.dart';
import 'package:islami_app_c18/model/sura_data.dart';
import 'package:islami_app_c18/modules/layout/quran/quran_details_view.dart';

class SuraItem extends StatelessWidget {
  final SuraData suraData;

  const SuraItem({super.key, required this.suraData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          QuranDetailsView.routeName,
          arguments: suraData,
        );
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Assets.images.imgSurNumberFrame.image(width: 50, height: 50),
              Text(
                suraData.id,
                style: theme.textTheme.titleLarge!.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(width: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                suraData.nameEn,
                style: theme.textTheme.titleLarge!.copyWith(
                  color: Colors.white,
                ),
              ),
              Text(
                "${suraData.suraAyaNumber} Verses  ",
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Spacer(),
          Text(
            suraData.nameAr,
            style: theme.textTheme.titleLarge!.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
