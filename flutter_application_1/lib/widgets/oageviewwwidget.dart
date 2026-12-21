import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/models/intromodel.dart';
import 'package:introduction_screen/introduction_screen.dart';

PageViewModel build_page_view_model(
  BuildContext context,
  IntroModel pageViewModelWrapper,
) {
  final description = pageViewModelWrapper.description?.trim();
  final hasDescription = description != null && description.isNotEmpty;

  return PageViewModel(
    decoration: PageDecoration(
      pageColor: Colors.transparent,
      fullScreen: false,
      imageFlex: 6,
      bodyFlex: 3,
      contentMargin: EdgeInsets.zero,
      imagePadding: EdgeInsets.only(
        top: AppSpacing.introPageImageTopPadding,
        bottom: AppSpacing.introPageImageBottomPadding,
      ),
      // top هنا هو اللي بينزّل العنوان لتحت
      titlePadding: EdgeInsets.only(
        left: AppSpacing.introPageTitleHorizontalPadding,
        right: AppSpacing.introPageTitleHorizontalPadding,
        top: AppSpacing.introPageTitleTopPadding,
        bottom: AppSpacing.introPageTitleBottomPadding,
      ),
      bodyPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.introPageBodyHorizontalPadding,
      ),
    ),
    image: SizedBox(
      width: double.infinity,
      child: Image.asset(
        pageViewModelWrapper.image,
        fit: BoxFit.contain,
        alignment: Alignment.center,
      ),
    ),
    titleWidget: Text(
      pageViewModelWrapper.title,
      textAlign: TextAlign.center,
      style: AppTextStyle.headlineForOnboarfingPage,
    ),
    bodyWidget: !hasDescription
        ? const SizedBox.shrink()
        : Text(
            description,
            textAlign: TextAlign.center,
            style:
                pageViewModelWrapper.descriptionStyle ??
                AppTextStyle.headlineForOnboarfingPageDescription,
          ),
    useRowInLandscape: false,
  );
}
