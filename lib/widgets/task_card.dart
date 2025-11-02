// task_card.dart
import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final DateTime date;
  final VoidCallback onDone;

  TaskCard({
    required this.title,
    required this.description,
    required this.date,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Text(description, style: TextStyle(fontSize: 16)),

            Text(
              'Date: ${date.day}/${date.month}/${date.year}',
              style: TextStyle(color: Colors.grey[600]),
            ),
            ElevatedButton(child: Text('Done'), onPressed: onDone),
          ],
        ),
      ),
    );
  }
}
