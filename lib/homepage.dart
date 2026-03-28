import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final user=FirebaseAuth.instance.currentUser;

  Future<void> signOut() async {
    await GoogleSignIn.instance.disconnect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Homepage'),
      ),
      body: Center(child: Text('${user!.email}')),
      floatingActionButton: FloatingActionButton(onPressed: (()=>signOut()),
      child: Icon(Icons.login_rounded),
      ),
    );
  }
}