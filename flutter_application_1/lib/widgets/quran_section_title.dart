import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';

/// Section heading on the Quran screen, e.g. Most Recently or
/// Suras List, with the design padding around it.
class QuranSectionTitle extends StatelessWidget {
  final String title;
  final TextStyle style;

  const QuranSectionTitle({
    super.key,
    required this.title,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.quranScreenHorizontalPadding,
        right: AppSpacing.quranScreenHorizontalPadding,
        top: AppSpacing.quranSectionTitleTopGap,
        bottom: AppSpacing.quranSectionTitleBottomGap,
      ),
      child: Text(title, style: style),
    );
  }
}
