import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebasedemo/screens/add_task_page.dart';
import 'package:firebasedemo/widgets/task_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Tasks')),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('tasks').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return Center(child: Text('No Tasks Found'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              return Dismissible(
                key: ValueKey(index),
                onDismissed: (direction) {
                  if (direction == DismissDirection.endToStart) {
                    setState(() {
                      FirebaseFirestore.instance
                          .collection('tasks')
                          .doc(snapshot.data!.docs[index].id)
                          .delete();
                    });
                  }
                },
                child: TaskCard(
                  title: snapshot.data!.docs[index]['title'],
                  description: snapshot.data!.docs[index]['description'],
                  date:
                      (snapshot.data!.docs[index]['date']?.toDate()) ??
                      DateTime.now(),
                  onDone: () {
                    // implement task completion
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTaskPage()),
          );
        },
      ),
    );
  }
}
