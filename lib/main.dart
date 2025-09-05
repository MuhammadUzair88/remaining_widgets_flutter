import 'package:flutter/material.dart';
import 'package:remaining_widgets_flutter/pastpapersquestions.dart';
// import 'package:remaining_widgets_flutter/screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: pastpapersquestions());
  }
}
