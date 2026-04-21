     import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  final user = TextEditingController();
  final pass = TextEditingController();

  void login(context) {
    if (user.text == "admin" && pass.text == "1234") {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => HomePage()));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Invalid Login")));
    }
  }

  @override
  Widget build(context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            color: Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.school, size: 60, color: Colors.red),

                  SizedBox(height: 10),

                  Text("Student Login",
                      style: TextStyle(fontSize: 22, color: Colors.white)),

                  SizedBox(height: 20),

                  TextField(
                    controller: user,
                    decoration: InputDecoration(
                      labelText: "Username",
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),

                  SizedBox(height: 10),

                  TextField(
                    controller: pass,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: Icon(Icons.lock),
                    ),
                    obscureText: true,
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () => login(context),
                    child: Text("LOGIN"),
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