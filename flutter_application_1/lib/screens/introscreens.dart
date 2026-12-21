import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/core/text_in_app.dart';
import 'package:flutter_application_1/models/intromodel.dart';
import 'package:flutter_application_1/screens/NavigationBarScreen.dart';
import 'package:flutter_application_1/widgets/oageviewwwidget.dart';
import 'package:introduction_screen/introduction_screen.dart';

class Introscreens extends StatelessWidget {
  const Introscreens({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppColors.secondColor,
      body: SafeArea(
        child: Column(
          children: [
            // اللوجو ثابت فوق
            SizedBox(
              height: screenSize.height * AppSpacing.introLogoHeightRatio,
              child: Image.asset(
                AppConstants.islamiLogo,
                width: screenSize.width * AppSpacing.introLogoWidthRatio,
                fit: BoxFit.contain,
              ),
            ),
            // الانترو سكرين بياخد باقي المساحة بس
            Expanded(
              child: IntroductionScreen(
                nextSemantic: TextInApp.nextButton,
                next: Text(
                  TextInApp.nextButton,
                  style: AppTextStyle.navigationsButtonsForOnboarding,
                ),
                dotsDecorator: DotsDecorator(
                  activeColor: AppColors.primaryColor,
                  color: AppColors.indicatorColor,
                  size: Size(
                    AppSpacing.introIndicatorInactiveWidth,
                    AppSpacing.onboardingIndicatorHeight,
                  ),
                  activeSize: Size(
                    AppSpacing.introIndicatorActiveWidth,
                    AppSpacing.onboardingIndicatorHeight,
                  ),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppSpacing.introIndicatorRadius),
                    ),
                  ),
                ),
                showBackButton: true,
                back: Text(
                  TextInApp.backButton,
                  style: AppTextStyle.navigationsButtonsForOnboarding,
                ),
                // ده اللي بيشيل الخط الأحمر: الـ dots ياخدوا مساحة أكبر
                skipOrBackFlex: 1,
                dotsFlex: 2,
                nextFlex: 1,
                globalBackgroundColor: AppColors.secondColor,
                pages: [
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: TextInApp.welcomeToIslmiApp,
                      image: AppConstants.onboardingWelcomeFrame,
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: TextInApp.welcomeToIslami,
                      description: TextInApp.welcomeToIslamiDescription,
                      image: AppConstants.onboardingKaaba,
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: TextInApp.readingtheQuran,
                      description: TextInApp.readingtheQuranDescription,
                      image: AppConstants.onboardingReadingQuran,
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: TextInApp.bearish,
                      description: TextInApp.bearishDescription,
                      image: AppConstants.onboardingBearish,
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: TextInApp.holyQuranRadio,
                      description: TextInApp.holyQuranRadioDescription,
                      image: AppConstants.onboardingQuranRadio,
                    ),
                  ),
                ],
                showNextButton: true,
                done: Text(
                  TextInApp.finishButton,
                  style: AppTextStyle.navigationsButtonsForOnboarding,
                ),
                onDone: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Navigationbarscreen(),
                    ),
                  );
                  // On button pressed
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
