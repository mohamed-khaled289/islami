// import 'dart:math' as math;

// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/core/app_colors.dart';
// import 'package:flutter_application_1/core/app_constants.dart';
// import 'package:flutter_application_1/core/app_spacing.dart';
// import 'package:flutter_application_1/core/app_text_style.dart';
// import 'package:flutter_application_1/core/text_in_app.dart';
// import 'package:flutter_application_1/models/sura_model.dart';
// import 'package:flutter_application_1/widgets/app_logo_header.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// /// Quran tab: fixed logo, sura search, Most Recently cards and the
// /// full Suras List over the shaded background.
// class Quranpage extends StatefulWidget {
//   const Quranpage({super.key});

//   @override
//   State<Quranpage> createState() => _QuranpageState();
// }

// class _QuranpageState extends State<Quranpage> {
//   String searchText = '';

//   // Suras shown in Most Recently, as in the design (Al-Anbiya first,
//   // then Al-Fatiha), followed by a couple more so the row scrolls.
//   static const List<int> recentlySuraNumbers = [21, 1, 18, 36];

//   List<SuraModel> get filteredSuras {
//     if (searchText.isEmpty) return quranSuras;
//     final query = searchText.toLowerCase();
//     return quranSuras
//         .where(
//           (sura) =>
//               sura.englishName.toLowerCase().contains(query) ||
//               sura.arabicName.contains(searchText),
//         )
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Positioned.fill(
//           child: Image.asset(
//             AppConstants.quranScreenBackground,
//             fit: BoxFit.cover,
//           ),
//         ),
//         Positioned.fill(
//           child: Container(
//             color: AppColors.secondColor.withValues(
//               alpha: AppSpacing.quranBackgroundShadeOpacity,
//             ),
//           ),
//         ),
//         SafeArea(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const AppLogoHeader(),
//               SizedBox(height: AppSpacing.quranSearchTopGapAfterLogo),
//               Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacing.quranScreenHorizontalPadding,
//                 ),
//                 child: _buildSearchField(),
//               ),
//               Padding(
//                 padding: EdgeInsets.only(
//                   left: AppSpacing.quranScreenHorizontalPadding,
//                   right: AppSpacing.quranScreenHorizontalPadding,
//                   top: AppSpacing.quranSectionTitleTopGap,
//                   bottom: AppSpacing.quranSectionTitleBottomGap,
//                 ),
//                 child: Text(
//                   TextInApp.mostRecently,
//                   style: AppTextStyle.mostRecentlyStyle,
//                 ),
//               ),
//               _buildRecentlyList(),
//               Padding(
//                 padding: EdgeInsets.only(
//                   left: AppSpacing.quranScreenHorizontalPadding,
//                   right: AppSpacing.quranScreenHorizontalPadding,
//                   top: AppSpacing.quranSectionTitleTopGap,
//                   bottom: AppSpacing.quranSectionTitleBottomGap,
//                 ),
//                 child: Text(
//                   TextInApp.surasList,
//                   style: AppTextStyle.surasList,
//                 ),
//               ),
//               Expanded(child: _buildSurasList()),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSearchField() {
//     final border = OutlineInputBorder(
//       borderRadius: BorderRadius.circular(
//         AppSpacing.quranSearchBorderRadius,
//       ),
//       borderSide: BorderSide(
//         color: AppColors.primaryColor,
//         width: AppSpacing.quranSearchBorderWidth,
//       ),
//     );
//     return TextField(
//       onChanged: (value) {
//         setState(() {
//           searchText = value.trim();
//         });
//       },
//       style: AppTextStyle.hintTextForSearchBar,
//       decoration: InputDecoration(
//         hintText: TextInApp.suraName,
//         hintStyle: AppTextStyle.hintTextForSearchBar,
//         prefixIcon: Padding(
//           padding: EdgeInsets.all(AppSpacing.quranSearchIconPadding),
//           child: Container(
//             width: AppSpacing.quranSearchIconBoxSize,
//             height: AppSpacing.quranSearchIconBoxSize,
//             decoration: BoxDecoration(
//               color: AppColors.primaryColor,
//               borderRadius: BorderRadius.circular(
//                 AppSpacing.quranSearchIconRadius,
//               ),
//             ),
//             padding: EdgeInsets.all(AppSpacing.quranSearchIconPadding),
//             child: SvgPicture.asset(
//               AppConstants.quranIcon,
//               colorFilter: ColorFilter.mode(
//                 AppColors.secondColor,
//                 BlendMode.srcIn,
//               ),
//             ),
//           ),
//         ),
//         enabledBorder: border,
//         focusedBorder: border,
//       ),
//     );
//   }

//   Widget _buildRecentlyList() {
//     return SizedBox(
//       height: AppSpacing.quranRecentCardHeight,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: EdgeInsets.symmetric(
//           horizontal: AppSpacing.quranScreenHorizontalPadding,
//         ),
//         itemCount: recentlySuraNumbers.length,
//         separatorBuilder: (context, index) =>
//             SizedBox(width: AppSpacing.quranRecentCardGap),
//         itemBuilder: (context, index) {
//           final sura = quranSuras[recentlySuraNumbers[index] - 1];
//           return Container(
//             width: AppSpacing.quranRecentCardWidth,
//             padding: EdgeInsets.all(AppSpacing.quranRecentCardPadding),
//             decoration: BoxDecoration(
//               color: AppColors.primaryColor,
//               borderRadius: BorderRadius.circular(
//                 AppSpacing.quranRecentCardRadius,
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         sura.englishName,
//                         style: AppTextStyle.mostRecentlySuras,
//                       ),
//                       Text(
//                         sura.arabicName,
//                         style: AppTextStyle.mostRecentlySuras,
//                       ),
//                       const Spacer(),
//                       Text(
//                         '${sura.versesCount} Verses',
//                         style: AppTextStyle.versesNumber,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Image.asset(
//                   AppConstants.quranSurahIllustration,
//                   width: AppSpacing.quranRecentCardImageWidth,
//                   fit: BoxFit.contain,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildSurasList() {
//     final suras = filteredSuras;
//     return ListView.separated(
//       padding: EdgeInsets.only(
//         left: AppSpacing.quranScreenHorizontalPadding,
//         right: AppSpacing.quranScreenHorizontalPadding,
//         bottom: AppSpacing.quranListBottomPadding,
//       ),
//       itemCount: suras.length,
//       separatorBuilder: (context, index) => Divider(
//         color: AppColors.whiteColor,
//         indent: AppSpacing.quranSuraRowDividerIndent,
//       ),
//       itemBuilder: (context, index) {
//         final sura = suras[index];
//         return Padding(
//           padding: EdgeInsets.symmetric(
//             vertical: AppSpacing.quranSuraRowVerticalPadding,
//           ),
//           child: Row(
//             children: [
//               _SuraNumberStar(number: sura.number),
//               SizedBox(width: AppSpacing.quranSuraRowTextGap),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(sura.englishName, style: AppTextStyle.surasName),
//                     Text(
//                       '${sura.versesCount} Verses',
//                       style: AppTextStyle.versesNumberinSurasList,
//                     ),
//                   ],
//                 ),
//               ),
//               Text(sura.arabicName, style: AppTextStyle.surasName),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// /// The eight-point star outline holding the sura number, as in the
// /// design: two rotated square outlines with the number centered.
// class _SuraNumberStar extends StatelessWidget {
//   final int number;

//   const _SuraNumberStar({required this.number});

//   @override
//   Widget build(BuildContext context) {
//     final size = AppSpacing.quranSuraNumberStarSize;
//     final square = Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: AppColors.whiteColor,
//           width: AppSpacing.quranSuraNumberStarBorderWidth,
//         ),
//         borderRadius: BorderRadius.circular(
//           AppSpacing.quranSuraNumberStarRadius,
//         ),
//       ),
//     );
//     return SizedBox(
//       width: size,
//       height: size,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           square,
//           Transform.rotate(angle: math.pi / 4, child: square),
//           Text('$number', style: AppTextStyle.versesNumberinSurasList),
//         ],
//       ),
//     );
//   }
// }
