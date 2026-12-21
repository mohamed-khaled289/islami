import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/core/app_spacing.dart';

/// The fixed Islami logo (wordmark with the mosque) shown at the top
/// of every main screen.
class AppLogoHeader extends StatelessWidget {
  const AppLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.appLogoHeaderTopPadding),
      child: Center(
        child: Image.asset(
          AppConstants.islamiLogo,
          width: AppSpacing.appLogoHeaderWidth,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
