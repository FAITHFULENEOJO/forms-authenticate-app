import 'package:csc315/screens/forgot_password_screen.dart';
import 'package:csc315/screens/register_screen.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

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
                  "assets/images/login.jpg"
                ),

                TextField(
                  decoration: InputDecoration(
                      hintText: 'Email'
                  ),
               ),
                SizedBox(height: 25,),
                TextField(
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(
                    hintText: 'password'
                  ),
                ),
                  SizedBox(height: 25,),
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                        MaterialPageRoute(builder:
                            (BuildContext context)=> ForgotPassword(),
                        ),
                      );
                    }, child: Text('Forgot Password', style: TextStyle(fontSize: 20, color: Colors.deepPurpleAccent))),
                  SizedBox(height: 25,),
                  ElevatedButton(onPressed: (){},
                      child: Text('Login', style: TextStyle(color: Colors.deepPurpleAccent),)),
                  SizedBox(height: 25,),
                  InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> Register()
                      ),
                      );
                    },
                    child: Text('Don\'t have an account? Register', style: TextStyle(fontSize: 18, color: Colors.deepPurpleAccent)))

                ],
        ),
     )
    ));
  }
}
