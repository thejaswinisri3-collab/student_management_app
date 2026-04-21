import 'package:flutter/material.dart';
import '../models/student.dart';
import 'add_student.dart';
import 'view_students.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),

      drawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          children: [
            DrawerHeader(
              child: Column(
                children: [
                  Icon(Icons.admin_panel_settings,
                      size: 50, color: Colors.red),
                  SizedBox(height: 10),
                  Text("Admin Panel",
                      style: TextStyle(color: Colors.white))
                ],
              ),
            ),

            ListTile(
              leading: Icon(Icons.person_add, color: Colors.red),
              title: Text("Add Student"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AddStudent(() {
                          setState(() {});
                        })));
              },
            ),

            ListTile(
              leading: Icon(Icons.list, color: Colors.red),
              title: Text("View Applicants"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ViewStudents()));
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            // 🔥 Welcome Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Welcome Admin 👋",
                style: TextStyle(fontSize: 20),
              ),
            ),

            SizedBox(height: 20),

            // 🔥 Count Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(Icons.people, size: 40, color: Colors.red),
                  SizedBox(height: 10),
                  Text("Total Applicants",
                      style: TextStyle(color: Colors.white)),
                  SizedBox(height: 5),
                  Text("${students.length}",
                      style: TextStyle(
                          fontSize: 30,
                          color: Colors.red,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}