import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/exam.dart';

class WidgetDetail extends StatelessWidget {
  final Exam exam;
  final String timeLeft;
  const WidgetDetail({super.key,required this.exam,required this.timeLeft});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Text(
                exam.name,
                style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Divider(height: 30,color: Colors.black54,thickness: 2,),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Date\n${DateFormat('dd.MM.yyyy HH:mm').format(exam.dateTime)}',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Divider(height: 30,color: Colors.black54,thickness: 2,),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Exam in\n$timeLeft',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Divider(height: 30,color: Colors.black,thickness: 2,),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Room\n${exam.rooms.join(', ')}',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

}