import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_application_1/screens/quranpage.dart';
import 'package:flutter_application_1/widgets/app_logo_header.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Navigationbarscreen extends StatefulWidget {
  const Navigationbarscreen({super.key});

  @override
  State<Navigationbarscreen> createState() => _NavigationbarscreenState();
}

class _NavigationbarscreenState extends State<Navigationbarscreen> {
  int selectedindex = 0;

  final List<Widget> screens = const [
    Quranpage(),
    Center(child: Text('Hadith')),
    Center(child: Text('Sebha')),
    Center(child: Text('Radio')),
    Center(child: Text('Time')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppConstants.appBackground, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(
              color: AppColors.secondColor.withValues(alpha: 0.94),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 30.h),
            child: screens[selectedindex],
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(bottom: false, child: AppLogoHeader()),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.primaryColor,
        surfaceTintColor: Colors.transparent,
        indicatorColor: const Color(0xff3A3A3A),
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        selectedIndex: selectedindex,
        onDestinationSelected: (index) {
          setState(() {
            selectedindex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: SvgPicture.asset(AppConstants.quranIcon),
            selectedIcon: SvgPicture.asset(
              AppConstants.quranIcon,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            label: 'Quran',
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AppConstants.hadithIcon),
            selectedIcon: SvgPicture.asset(
              AppConstants.hadithIcon,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            label: 'Hadith',
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AppConstants.sebhaIcon),
            selectedIcon: SvgPicture.asset(
              AppConstants.sebhaIcon,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            label: 'Sebha',
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AppConstants.radioIcon),
            selectedIcon: SvgPicture.asset(
              AppConstants.radioIcon,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            label: 'Radio',
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AppConstants.prayerTimeIcon),
            selectedIcon: SvgPicture.asset(
              AppConstants.prayerTimeIcon,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}
