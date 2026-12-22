import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/sura_model.dart';

/// One row in the Suras List: number star, English name and verse
/// count on the left, Arabic name on the right.
class SuraListTile extends StatelessWidget {
  const SuraListTile({super.key, required this.sura});

  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    const nameStyle = TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );

    return Row(
      children: [
        // النجمة اللي فيها رقم السورة
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: const ShapeDecoration(
            shape: StarBorder(
              points: 8,
              innerRadiusRatio: 0.75,
              side: BorderSide(color: Colors.white, width: 3),
            ),
          ),
          child: Text(
            '${sura.number}',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(sura.englishName, style: nameStyle),
              Text(
                '${sura.versesCount} Verses',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        Text(sura.arabicName, style: nameStyle),
      ],
    );
  }
}
