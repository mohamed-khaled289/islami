import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/models/sura_model.dart';

class SuraCard extends StatelessWidget {
  const SuraCard({super.key, required this.sura});

  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE2BE7F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(sura.englishName, style: AppTextStyle.mostRecentlySuras),
                Text(
                  sura.arabicName,
                  textDirection: TextDirection.rtl,
                  style: AppTextStyle.mostRecentlySuras,
                ),
                Text(
                  '${sura.versesCount} Verses',
                  style: AppTextStyle.versesNumber,
                ),
              ],
            ),
          ),
          // حط اسم صورة المصحف من AppConstants وشيل الـ comment
          Image.asset(AppConstants.hadithCardBackground, width: 120),
        ],
      ),
    );
  }
}
