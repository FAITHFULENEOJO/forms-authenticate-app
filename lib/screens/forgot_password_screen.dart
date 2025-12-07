import 'package:flutter/material.dart';


class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text('CSC315', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/forgot.jpg"
            ),
            Text('Forgot Password', style: TextStyle(fontSize: 30, color: Colors.deepPurpleAccent), ),
            TextField(
              decoration: InputDecoration(
                  hintText: 'Input Email'
              ),
            ),
            SizedBox(height: 25,),
            ElevatedButton(onPressed: (){}, child: Text('Send Link', style: TextStyle(color: Colors.deepPurpleAccent),)),
          ],
        ),
      )
    ));
  }
}
