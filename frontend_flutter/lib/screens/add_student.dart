import 'package:flutter/material.dart';
import '../models/student.dart';

class AddStudent extends StatefulWidget {
  final Function refresh;

  AddStudent(this.refresh);

  @override
  _AddStudentState createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final course = TextEditingController();
final department = TextEditingController();
  bool isAlpha(String value) {
    return RegExp(r'^[A-Za-z ]+$').hasMatch(value);
  }

  bool isEmail(String value) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value);
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      students.add(
        Student(
          name: name.text.trim(),
          email: email.text.trim(),
          course: course.text.trim(),
         
        ),
      );

      widget.refresh();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Student Added Successfully")),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: Text("Add Student"),
        backgroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Card(
          color: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                children: [

                  // 🔥 ICON HEADER
                  Icon(Icons.person_add, size: 60, color: Colors.red),

                  SizedBox(height: 10),

                  Text(
                    "Add New Student",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),

                  SizedBox(height: 20),

                  // 👤 NAME
                  TextFormField(
                    controller: name,
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      labelText: "Name",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.person, color: Colors.red),

                      filled: true,
                      fillColor: Colors.black,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter name";
                      }
                      if (!isAlpha(value)) {
                        return "Only alphabets allowed";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  // 📧 EMAIL
                  TextFormField(
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.email, color: Colors.red),

                      filled: true,
                      fillColor: Colors.black,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter email";
                      }
                      if (!isEmail(value)) {
                        return "Invalid email format";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  // 🏫 COURSE
                  TextFormField(
                    controller: course,
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      labelText: "Course",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.book, color: Colors.red),

                      filled: true,
                      fillColor: Colors.black,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter course";
                      }
                      if (!isAlpha(value)) {
                        return "Only alphabets allowed";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 25),

                  // 🔥 BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: submit,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Text(
                        "SAVE STUDENT",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}