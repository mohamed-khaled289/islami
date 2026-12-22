import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_spacing.dart';

/// Quran screen background image with the dark shade over it.
class QuranBackground extends StatelessWidget {
  const QuranBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            AppConstants.quranScreenBackground,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Container(
            color: AppColors.secondColor.withValues(
              alpha: AppSpacing.quranBackgroundShadeOpacity,
            ),
          ),
        ),
      ],
    );
  }
}
