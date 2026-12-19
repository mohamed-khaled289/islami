import 'package:flutter/material.dart';

class IntroModel {
  final String image;
  final String title;
  final String? description;
  final TextStyle? descriptionStyle;

  const IntroModel({
    required this.image,
    required this.title,
    this.description,
    this.descriptionStyle,
  });
}
