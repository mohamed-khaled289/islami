import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/sura_number_star.dart';

/// One row in the Suras List: number star, English name and verses
/// count on the left, Arabic name on the right.
class SuraListTile extends StatelessWidget {
  final SuraModel sura;

  const SuraListTile({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.quranSuraRowVerticalPadding,
      ),
      child: Row(
        children: [
          SuraNumberStar(number: sura.number),
          SizedBox(width: AppSpacing.quranSuraRowTextGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sura.englishName, style: AppTextStyle.surasName),
                Text(
                  '${sura.versesCount} Verses',
                  style: AppTextStyle.versesNumberinSurasList,
                ),
              ],
            ),
          ),
          Text(sura.arabicName, style: AppTextStyle.surasName),
        ],
      ),
    );
  }
}
