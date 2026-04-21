import 'package:flutter/material.dart';
import '../models/student.dart';

class EditStudent extends StatelessWidget {
  final int index;
  final Function refresh;

  EditStudent(this.index, this.refresh);

  @override
  Widget build(context) {
    final name = TextEditingController(text: students[index].name);
    final email = TextEditingController(text: students[index].email);
    final course = TextEditingController(text: students[index].course);

    return Scaffold(
      appBar: AppBar(title: Text("Edit Student")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name),
            TextField(controller: email),
            TextField(controller: course),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                students[index] = Student(
                  name: name.text,
                  email: email.text,
                  course: course.text,
                );
                refresh();
                Navigator.pop(context);
              },
              child: Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}