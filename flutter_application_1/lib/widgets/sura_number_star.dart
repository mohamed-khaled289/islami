import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';

/// The eight-point star outline holding the sura number, as in the
/// design: two rotated square outlines with the number centered.
class SuraNumberStar extends StatelessWidget {
  final int number;

  const SuraNumberStar({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    final size = AppSpacing.quranSuraNumberStarSize;
    final square = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.whiteColor,
          width: AppSpacing.quranSuraNumberStarBorderWidth,
        ),
        borderRadius: BorderRadius.circular(
          AppSpacing.quranSuraNumberStarRadius,
        ),
      ),
    );
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          square,
          Transform.rotate(angle: math.pi / 4, child: square),
          Text('$number', style: AppTextStyle.versesNumberinSurasList),
        ],
      ),
    );
  }
}
