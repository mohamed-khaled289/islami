import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/models/sura_model.dart';

/// Gold card for one sura in the Most Recently row.
class RecentlySuraCard extends StatelessWidget {
  final SuraModel sura;

  const RecentlySuraCard({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.quranRecentCardWidth,
      padding: EdgeInsets.all(AppSpacing.quranRecentCardPadding),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(
          AppSpacing.quranRecentCardRadius,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  sura.englishName,
                  style: AppTextStyle.mostRecentlySuras,
                ),
                Text(
                  sura.arabicName,
                  style: AppTextStyle.mostRecentlySuras,
                ),
                const Spacer(),
                Text(
                  '${sura.versesCount} Verses',
                  style: AppTextStyle.versesNumber,
                ),
              ],
            ),
          ),
          Image.asset(
            AppConstants.quranSurahIllustration,
            width: AppSpacing.quranRecentCardImageWidth,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
