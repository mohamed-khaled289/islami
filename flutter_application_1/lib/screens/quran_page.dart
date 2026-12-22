import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/core/text_in_app.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/app_logo_header.dart';
import 'package:flutter_application_1/widgets/quran_background.dart';
import 'package:flutter_application_1/widgets/quran_search_field.dart';
import 'package:flutter_application_1/widgets/quran_section_title.dart';
import 'package:flutter_application_1/widgets/recently_suras_list.dart';
import 'package:flutter_application_1/widgets/suras_list_view.dart';

/// Quran tab: fixed logo, sura search, Most Recently cards and the
/// full Suras List over the shaded background.
class Quranpage extends StatefulWidget {
  const Quranpage({super.key});

  @override
  State<Quranpage> createState() => _QuranpageState();
}

class _QuranpageState extends State<Quranpage> {
  String searchText = '';

  // Suras shown in Most Recently, as in the design (Al-Anbiya first,
  // then Al-Fatiha), followed by a couple more so the row scrolls.
  static const List<int> recentlySuraNumbers = [21, 1, 18, 36];

  List<SuraModel> get filteredSuras {
    if (searchText.isEmpty) return quranSuras;
    final query = searchText.toLowerCase();
    return quranSuras
        .where(
          (sura) =>
              sura.englishName.toLowerCase().contains(query) ||
              sura.arabicName.contains(searchText),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: QuranBackground()),
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLogoHeader(),
              SizedBox(height: AppSpacing.quranSearchTopGapAfterLogo),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.quranScreenHorizontalPadding,
                ),
                child: QuranSearchField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value.trim();
                    });
                  },
                ),
              ),
              QuranSectionTitle(
                title: TextInApp.mostRecently,
                style: AppTextStyle.mostRecentlyStyle,
              ),
              const RecentlySurasList(suraNumbers: recentlySuraNumbers),
              QuranSectionTitle(
                title: TextInApp.surasList,
                style: AppTextStyle.surasList,
              ),
              Expanded(child: SurasListView(suras: filteredSuras)),
            ],
          ),
        ),
      ],
    );
  }
}
