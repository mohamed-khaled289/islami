import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/sura_list_tile.dart';

/// Vertical Suras List with a divider between rows.
///
/// Used on its own when the list has a bounded height. Inside a page
/// that scrolls as a whole, use [SurasSliverList] instead.
class SurasListView extends StatelessWidget {
  final List<SuraModel> suras;

  const SurasListView({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(
        left: AppSpacing.quranScreenHorizontalPadding,
        right: AppSpacing.quranScreenHorizontalPadding,
        bottom: AppSpacing.quranListBottomPadding,
      ),
      itemCount: suras.length,
      separatorBuilder: (context, index) => _suraDivider(),
      itemBuilder: (context, index) => SuraListTile(sura: suras[index]),
    );
  }
}

/// The same Suras List as a sliver, for a page that scrolls as one
/// piece (header plus list), so the list keeps the whole viewport and
/// never gets squeezed into a sliver of space.
class SurasSliverList extends StatelessWidget {
  final List<SuraModel> suras;

  const SurasSliverList({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.only(
        left: AppSpacing.quranScreenHorizontalPadding,
        right: AppSpacing.quranScreenHorizontalPadding,
        bottom: AppSpacing.quranListBottomPadding,
      ),
      sliver: SliverList.separated(
        itemCount: suras.length,
        separatorBuilder: (context, index) => _suraDivider(),
        itemBuilder: (context, index) => SuraListTile(sura: suras[index]),
      ),
    );
  }
}

Widget _suraDivider() {
  return Divider(
    color: AppColors.whiteColor,
    indent: AppSpacing.quranSuraRowDividerIndent,
    endIndent: AppSpacing.quranSuraRowDividerIndent,
    thickness: 1,
  );
}
