import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../widgets/Detail.dart';

class ExamDetails extends StatelessWidget {
  // final Exam exam;

  const ExamDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final difference = exam.dateTime.difference(DateTime.now());
    String timeLeft;
    final Past = difference.isNegative;

    if (difference.isNegative) {
      timeLeft = 'Passed before ${difference.inDays.abs()} days';
    } else {
      final days = difference.inDays;
      final hours = difference.inHours % 24;
      timeLeft = "For ${days} days and ${hours} hour";
    }
    // final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Past ? Colors.red.shade600 : Colors.blue.shade600,
        title: Text(exam.name,style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.bold),),
      ),
      body: Container(
        color: Colors.grey.shade500,
        child: Column(

          children: [
            WidgetDetail(timeLeft:timeLeft,exam: exam,)
          ],
        ),
      ),
    );
  }
}