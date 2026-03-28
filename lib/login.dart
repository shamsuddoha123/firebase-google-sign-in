//import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  Future<void> login() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;

    await googleSignIn.authenticate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: (() => login()),
          child: Padding(padding: EdgeInsets.all(8.0),
          child: Text("Sign In with Google", style: TextStyle(fontSize: 25),),
        ),
      ),
    )
    );
  }
}