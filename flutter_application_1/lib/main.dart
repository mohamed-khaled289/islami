import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/introscreens.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Introscreens(),
    );
  }
}
