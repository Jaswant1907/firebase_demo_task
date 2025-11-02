// date_card.dart
import 'package:flutter/material.dart';

class DateCard extends StatelessWidget {
  final DateTime date;
  DateCard({required this.date});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue[100],
      margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Text(
          '${date.day}/${date.month}/${date.year}',
          style: TextStyle(
            fontSize: 16,
            color: Colors.blue[900],
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
