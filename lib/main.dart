import 'package:flutter/material.dart';
import 'package:lab1_mis/screens/exam_detail_screen.dart';

import 'screens/exam_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      routes: {
        "/": (context) => const ExamList(title: 'Распоред за испити - 223243'),
        "/details": (context) => const ExamDetails(),
      },
    );
  }
}