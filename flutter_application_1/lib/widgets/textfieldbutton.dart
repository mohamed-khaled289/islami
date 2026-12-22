import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_constants.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value) {
        debugPrint(value);
      },
      style: const TextStyle(color: Colors.white),
      cursorColor: const Color(0xFFE2BE7F),
      decoration: InputDecoration(
        hintText: 'Sura Name',
        hintStyle: const TextStyle(color: Colors.white),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12),
          child: SvgPicture.asset(
            AppConstants.quranIcon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              Color(0xFFE2BE7F),
              BlendMode.srcIn,
            ),
          ),
        ),
        filled: true,
        fillColor: Colors.black54,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2BE7F)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2BE7F), width: 2),
        ),
      ),
    );
  }
}
