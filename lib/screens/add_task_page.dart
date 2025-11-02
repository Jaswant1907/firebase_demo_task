import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebasedemo/widgets/image_pick_container.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class AddTaskPage extends StatefulWidget {
  @override
  _AddTaskPageState createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? selectedDate;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> uloadTaskToDb() async {
    try {
      final id = const Uuid().v4();

      // final imageRef = FirebaseStorage.instance.ref('image').child(id);

      // final uploadTask = imageRef.putFile();

      // final taskSnapshot = await uploadTask;

      // final imageUrl = await taskSnapshot.ref.getDownloadURL();

      // print(imageUrl);

      await FirebaseFirestore.instance.collection('tasks').doc(id).set({
        'title': _titleController.text,
        'description': _descriptionController.text,
        'date': selectedDate,
        'createdAt': DateTime.now(),
        'creator': FirebaseAuth.instance.currentUser!.uid,
        //'userId': FirebaseAuth.instance.currentUser?.uid,
      });
      print(id);
    } on FirebaseException catch (e) {
      print(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Task')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 14,
          children: [
            ImagePickContainer(),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),

            ElevatedButton(
              child: Text(
                selectedDate == null ? 'Pick Date' : selectedDate.toString(),
              ),
              onPressed: () async {
                selectedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2022),
                  lastDate: DateTime(2030),
                );
                setState(() {});
              },
            ),

            ElevatedButton(
              child: Text('Add Task'),
              onPressed: () async {
                await uloadTaskToDb();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
