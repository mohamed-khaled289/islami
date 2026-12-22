import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/core/app_spacing.dart';
import 'package:flutter_application_1/models/sura_model.dart';
import 'package:flutter_application_1/widgets/sura_list_tile.dart';

/// Vertical Suras List with a divider between rows.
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
      separatorBuilder: (context, index) => Divider(
        color: AppColors.whiteColor,
        indent: AppSpacing.quranSuraRowDividerIndent,
        endIndent: AppSpacing.quranSuraRowDividerIndent,
        thickness: 1,
      ),
      itemBuilder: (context, index) {
        return SuraListTile(sura: suras[index]);
      },
    );
  }
}
