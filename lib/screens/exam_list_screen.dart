import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/Grid.dart';


class ExamList extends StatefulWidget {
  const ExamList({super.key, required this.title});

  final String title;

  @override
  State<ExamList> createState() => _ExamListState();
}

class _ExamListState extends State<ExamList> {
  List<Exam> get exams {
    final list = [
      Exam(
        name: 'Структурно Програмирање',
        dateTime: DateTime(2024, 11, 15, 9, 0),
        rooms: ['Lab 200ab'],
      ),
      Exam(
        name: 'Дискретна Математика',
        dateTime: DateTime(2025, 11, 16, 13, 0),
        rooms: ['Lab 13'],
      ),
      Exam(
        name: 'Објектно Програмирање',
        dateTime: DateTime(2025, 11, 18, 10, 0),
        rooms: ['Lab12'],
      ),
      Exam(
        name: 'Оперативни Системи',
        dateTime: DateTime(2024, 11, 20, 14, 0),
        rooms: ['Lab 315'],
      ),
      Exam(
        name: 'Софтверско  инженерство',
        dateTime: DateTime(2022, 11, 21, 11, 0),
        rooms: ['Lab117'],
      ),
      Exam(
        name: 'Бази на податоци',
        dateTime: DateTime(2024, 11, 22, 15, 0),
        rooms: ['Lab 215'],
      ),
      Exam(
        name: 'Веб Програмирање',
        dateTime: DateTime(2025, 11, 23, 9, 0),
        rooms: ['Lab 200v'],
      ),
      Exam(
        name: 'Вовед во наука на податоци',
        dateTime: DateTime(2024, 11, 24, 12, 0),
        rooms: ['Lab 3'],
      ),
      Exam(
        name: 'Алгоритми и податочни структури',
        dateTime: DateTime(2025, 11, 23, 9, 0),
        rooms: ['Lab 200v'],
      ),
      Exam(
        name: 'Електронска и Мобилна Трговија',
        dateTime: DateTime(2025, 11, 24, 12, 0),
        rooms: ['Lab 3'],
      ),
    ];

    list.sort((b, a) => a.dateTime.compareTo(b.dateTime));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade800,
        title: Text(widget.title),
      ),
      body: Container(
        color: Colors.grey.shade300,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: ExamGrid(exams: exams),
        ),
      ),

      bottomNavigationBar: Container(
        color: Colors.yellow.shade800,
        padding: const EdgeInsets.all(12),
        child: Text(
          'Вкупно испити ${exams.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 36,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}