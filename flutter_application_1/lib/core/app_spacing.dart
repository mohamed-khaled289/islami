import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Spacing values for the Islami app, scaled once here with ScreenUtil
/// (design size 430x932) so screens use names only.
///
/// NOTE: these values were taken from the source app implementation
/// (a7medtahoun/islami) that was built from the Figma design, because
/// reading the Figma file directly hit the Starter-plan MCP call limit
/// before the UI screens could be read. A second Figma link to the UI
/// page (file h8Rh0xO1q3eISARZNspvY6) was also tried on 21 Dec 2026,
/// but the connected Figma account has no access to that file, so no
/// value below comes from Figma directly yet. Verify against Figma
/// once access is granted or the limit resets.
class AppSpacing {
  AppSpacing._();

  // Design frame size the app was built against (source app code:
  // ScreenUtilInit designSize). Raw values, not scaled: use for
  // ScreenUtilInit(designSize: Size(designWidth, designHeight)).
  static const double designWidth = 430;
  static const double designHeight = 932;

  // General screen padding (all onboarding pages).
  static double get screenHorizontalPadding => 16.w;
  static double get screenVerticalPadding => 16.h;

  // Onboarding logo height (pages 2-5; page 1 logo is shorter).
  static double get onboardingLogoHeight => 171.h;
  static double get onboardingWelcomeLogoHeight => 151.h;

  // Onboarding page 1 (welcome) gaps.
  static double get onboardingWelcomeLogoToFrameGap => 118.h;
  static double get onboardingWelcomeFrameToTitleGap => 117.13.h;

  // Onboarding page 2 (kaaba) gaps.
  static double get onboardingKaabaLogoToImageGap => 69.h;
  static double get onboardingKaabaImageToTitleGap => 39.75.h;
  static double get onboardingKaabaTitleToDescriptionGap => 39.75.h;

  // Onboarding page 3 (reading the Quran) gaps.
  static double get onboardingReadingLogoToImageGap => 50.5.h;
  static double get onboardingReadingImageToTitleGap => 50.5.h;
  static double get onboardingReadingTitleToDescriptionGap => 50.5.h;

  // Onboarding page 4 (bearish) gaps.
  static double get onboardingBearishLogoToImageGap => 56.h;
  static double get onboardingBearishImageToTitleGap => 41.25.h;
  static double get onboardingBearishTitleToDescriptionGap => 41.25.h;

  // Onboarding page 5 (Quran radio) gaps.
  static double get onboardingRadioLogoToImageGap => 41.25.h;
  static double get onboardingRadioImageToTitleGap => 41.25.h;
  static double get onboardingRadioTitleToDescriptionGap => 41.25.h;

  // Onboarding bottom row: Back/Next/Finish button padding.
  static double get onboardingNavButtonHorizontalPadding => 16.w;
  static double get onboardingNavButtonVerticalPadding => 12.h;

  // Onboarding page indicator dots.
  static double get onboardingIndicatorActiveWidth => 18.w;
  static double get onboardingIndicatorInactiveWidth => 7.w;
  static double get onboardingIndicatorHeight => 7.h;
  static double get onboardingIndicatorGap => 5.w;
  static double get onboardingIndicatorRadius => 100.r;

  // Quran screen search field.
  static double get quranScreenHorizontalPadding => 20.w;
  static double get quranSearchTopGap => 192.h;
  static double get quranSearchFieldHeight => 55.h;
  static double get quranSearchFieldRadius => 5.r;
  static double get quranSearchIconSize => 14.r;

  // Values used by the current intro screen code (added 21 Dec 2026
  // so no raw padding/size numbers remain in screens/widgets).

  // Intro logo size as a fraction of the screen (raw ratios, not
  // scaled: multiplied by MediaQuery size in the screen).
  static const double introLogoHeightRatio = 0.18;
  static const double introLogoWidthRatio = 0.7;

  // Intro page indicator dots as currently used in introscreens
  // (height reuses onboardingIndicatorHeight above: same 7).
  static double get introIndicatorInactiveWidth => 10.w;
  static double get introIndicatorActiveWidth => 22.w;
  static double get introIndicatorRadius => 25.r;

  // Intro page (PageViewModel) paddings in oageviewwwidget.
  static double get introPageImageTopPadding => 8.h;
  static double get introPageImageBottomPadding => 20.h;
  static double get introPageTitleHorizontalPadding => 24.w;
  static double get introPageTitleTopPadding => 40.h;
  static double get introPageTitleBottomPadding => 12.h;
  static double get introPageBodyHorizontalPadding => 24.w;

  // Quran screen (sizes estimated from the design screenshot on
  // 22 Dec 2026; Figma file itself is not accessible yet).
  static const double quranBackgroundShadeOpacity = 0.93;
  static double get appLogoHeaderWidth => 230.w;
  static double get appLogoHeaderTopPadding => 24.h;
  static double get quranSearchTopGapAfterLogo => 16.h;
  static double get quranSearchBorderWidth => 1.r;
  static double get quranSearchBorderRadius => 12.r;
  static double get quranSearchIconBoxSize => 34.r;
  static double get quranSearchIconRadius => 8.r;
  static double get quranSearchIconPadding => 6.r;
  static double get quranSectionTitleTopGap => 20.h;
  static double get quranSectionTitleBottomGap => 12.h;
  static double get quranRecentCardWidth => 280.w;
  static double get quranRecentCardHeight => 150.h;
  static double get quranRecentCardRadius => 16.r;
  static double get quranRecentCardGap => 12.w;
  static double get quranRecentCardPadding => 16.r;
  static double get quranRecentCardImageWidth => 120.w;
  static double get quranRecentCardTextGap => 10.h;
  static double get quranSuraRowVerticalPadding => 10.h;
  static double get quranSuraNumberStarSize => 44.r;
  static double get quranSuraNumberStarBorderWidth => 1.5.r;
  static double get quranSuraNumberStarRadius => 6.r;
  static double get quranSuraRowTextGap => 16.w;
  static double get quranSuraRowDividerIndent => 60.w;
  static double get quranListBottomPadding => 16.h;
}
