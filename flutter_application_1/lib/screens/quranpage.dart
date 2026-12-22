import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_constants.dart';

class Quranpage extends StatelessWidget {
  const Quranpage({super.key});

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
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xCC000000),
                  Color(0x80000000),
                  Color(0xE6000000),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
