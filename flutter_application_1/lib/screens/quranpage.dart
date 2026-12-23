import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/core/app_text_style.dart';
import 'package:flutter_application_1/core/text_in_app.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/quran_search_field.dart';
import 'package:flutter_application_1/widgets/quran_section_title.dart';
import 'package:flutter_application_1/widgets/recently_suras_list.dart';
import 'package:flutter_application_1/widgets/suras_list_view.dart';

/// Quran tab: fixed logo, sura search, Most Recently cards and the
/// full Suras List over the shaded background.
///
/// This is the only Quran page in the app: the older duplicate
/// quran_page.dart was removed so there is a single source for the
/// screen.
///
/// The search field, the section titles and the Suras List scroll as a
/// single view. When the list had only the space left under the header
/// it collapsed to a few pixels as soon as the keyboard opened, which
/// made the list unusable while searching.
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
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
            ],
          ),
        ),
        SurasSliverList(suras: filteredSuras),
      ],
    );
  }
}
