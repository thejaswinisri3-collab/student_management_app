import 'package:flutter/material.dart';
import '../models/student.dart';
import 'edit_student.dart';

class ViewStudents extends StatefulWidget {
  @override
  _ViewStudentsState createState() => _ViewStudentsState();
}

class _ViewStudentsState extends State<ViewStudents> {
  void refresh() {
    setState(() {});
  }

  void delete(int index) {
    students.removeAt(index);
    refresh();
  }

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text("Applicants")),

      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (c, i) {
          return Card(
            child: ListTile(
              title: Text(students[i].name),
              subtitle: Text(students[i].course),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditStudent(i, refresh),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => delete(i),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}