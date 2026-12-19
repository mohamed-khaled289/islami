import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/intromodel.dart';
import 'package:introduction_screen/introduction_screen.dart';

const Color _kGoldColor = Color(0xFFE2BE7F);

PageViewModel build_page_view_model(
  BuildContext context,
  IntroModel pageViewModelWrapper,
) {
  final description = pageViewModelWrapper.description?.trim();
  final hasDescription = description != null && description.isNotEmpty;

  return PageViewModel(
    decoration: const PageDecoration(
      pageColor: Colors.transparent,
      fullScreen: false,
      imageFlex: 6,
      bodyFlex: 3,
      contentMargin: EdgeInsets.zero,
      imagePadding: EdgeInsets.only(top: 8, bottom: 20),
      // top هنا هو اللي بينزّل العنوان لتحت
      titlePadding: EdgeInsets.only(left: 24, right: 24, top: 40, bottom: 12),
      bodyPadding: EdgeInsets.symmetric(horizontal: 24),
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
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    bodyWidget: !hasDescription
        ? const SizedBox.shrink()
        : Text(
            description,
            textAlign: TextAlign.center,
            style:
                pageViewModelWrapper.descriptionStyle ??
                const TextStyle(
                  color: _kGoldColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
          ),
    useRowInLandscape: false,
  );
}
