import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/recently_sura_card.dart';

/// Horizontal Most Recently row of sura cards.
class RecentlySurasList extends StatelessWidget {
  final List<int> suraNumbers;

  const RecentlySurasList({super.key, required this.suraNumbers});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.quranRecentCardHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.quranScreenHorizontalPadding,
        ),
        itemCount: suraNumbers.length,
        separatorBuilder: (context, index) =>
            SizedBox(width: AppSpacing.quranRecentCardGap),
        itemBuilder: (context, index) {
          final sura = quranSuras[suraNumbers[index] - 1];
          return RecentlySuraCard(sura: sura);
        },
      ),
    );
  }
}
