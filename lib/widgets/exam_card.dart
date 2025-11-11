import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details",arguments: exam,);
      },
      child: Card(
        color: isPast ? Colors.red[600] : Colors.blue[600],
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: isPast ? Colors.red.shade900 : Colors.blue.shade900,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(height: 60),
                  Expanded(
                    child: Text(
                      exam.name.split(' ').join(' '),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  SizedBox(height: 40),
                  Icon(Icons.date_range_rounded, color: Colors.white),
                  Text(
                    DateFormat('dd.MM.yyyy HH:mm').format(exam.dateTime),
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15,),
              Row(
                children: [
                  SizedBox(height: 40),
                  Icon(Icons.meeting_room_rounded, color: Colors.white),
                  Expanded(
                    child: Text(
                      exam.rooms.join(", "),
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}