import 'package:flutter/material.dart';


class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool _isChecked = false;
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _cpassword = TextEditingController();
  final TextEditingController _emailid = TextEditingController();
  final TextEditingController _mobileno = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text('Welcome To Register Page', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Container(
            padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
            child: SingleChildScrollView(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/sign_up.jpg",
              height: 120,
              width: 200,
            ),
            const Text("Enter User Personal Details", style: TextStyle(fontSize: 20, color: Colors.deepPurpleAccent,
            ),
            textAlign: TextAlign.center,
            ),
            SizedBox(
                height: 20
            ),

            // SizedBox(
            //   height: 20,
            // ),
            TextFormField(
              controller: _username,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter User Name";
                }
                return null;
              },
              style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black),
              decoration: InputDecoration(
                  errorStyle: const TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: Colors.red),
                  labelText: "Enter User Name",
                  labelStyle: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                      const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10))),
            ),
            const SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: _emailid,
              style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black),
              decoration: InputDecoration(
                  errorStyle: const TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: Colors.red),
                  labelText: "Enter User Email ID",
                  labelStyle: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                      const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10))),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: _mobileno,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter User Mobile Number";
                }
                return null;
              },
              style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black),
              decoration: InputDecoration(
                  errorStyle: const TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: Colors.red),
                  labelText: "Enter User Mobile Number",
                  labelStyle: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                      const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10))),
            ),
            const SizedBox(
              height: 20,
            ),
            TextFormField(
              obscureText: true,
              controller: _password,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter User Password";
                } else if (value.length < 6) {
                  return "Password should be greater then 5 digit";
                }
                return null;
              },
              style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black),
              decoration: InputDecoration(
                  errorStyle: const TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: Colors.red),
                  labelText: "Enter Password",
                  labelStyle: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                      const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10))),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              controller: _cpassword,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter Confirm Password";
                } else if (value.length < 6) {
                  return "Password should be greater then 5 digit";
                } else if (value != _password.text) {
                  return "Confirm Password not matches with Password";
                }
                return null;
              },
              style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black),
              decoration: InputDecoration(
                  errorStyle: const TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: Colors.red),
                  labelText: "Enter Confirm Password",
                  labelStyle: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                      const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(10)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10))),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Checkbox(
                    activeColor: Colors.blue,
                    value: _isChecked,
                    onChanged: (val) {
                      setState(() {
                        _isChecked = !_isChecked;
                      });
                    }),
                Flexible(
                  child:const Text("I Read and Agree to ",
                      style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 18,
                          color: Colors.black)),
                ),
                Flexible(
                  child:Container(
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom:
                            BorderSide(color: Colors.black, width: 1.0))),

                    child: const Text("Terms & Conditions.",
                        style: TextStyle(
                            fontStyle: FontStyle.italic,
                            fontSize: 18,
                            color: Colors.red)),
                  )  ),
              ],
            ),
            ElevatedButton(
              onPressed: (){},
              style:
              ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("SIGN IN",
                  style: TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black,
                  ),
              ),
            ),
        SizedBox(
          height: 20,
        ),
            const SizedBox(
              height: 20,
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child : Text('Already have an account? Login'),
            ),
          ],
        )
      ))
    )));
  }
}

