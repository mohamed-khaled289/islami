import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/core/text_in_app.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Search field for finding a sura by its English or Arabic name.
class QuranSearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const QuranSearchField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppSpacing.quranSearchBorderRadius,
      ),
      borderSide: BorderSide(
        color: AppColors.primaryColor,
        width: AppSpacing.quranSearchBorderWidth,
      ),
    );
    return TextField(
      onChanged: onChanged,
      style: AppTextStyle.hintTextForSearchBar,
      decoration: InputDecoration(
        hintText: TextInApp.suraName,
        hintStyle: AppTextStyle.hintTextForSearchBar,
        prefixIcon: Padding(
          padding: EdgeInsets.all(AppSpacing.quranSearchIconPadding),
          child: Container(
            width: AppSpacing.quranSearchIconBoxSize,
            height: AppSpacing.quranSearchIconBoxSize,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(
                AppSpacing.quranSearchIconRadius,
              ),
            ),
            padding: EdgeInsets.all(AppSpacing.quranSearchIconPadding),
            child: SvgPicture.asset(
              AppConstants.quranIcon,
              colorFilter: ColorFilter.mode(
                AppColors.secondColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}
