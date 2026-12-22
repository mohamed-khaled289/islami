import 'package:flutter/material.dart';

class SuraNumberStar extends StatelessWidget {
  const SuraNumberStar({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: const ShapeDecoration(
        shape: StarBorder(
          points: 8,
          innerRadiusRatio: 0.76,
          side: BorderSide(color: Colors.white, width: 4),
        ),
      ),
      child: Text(
        '$number',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
