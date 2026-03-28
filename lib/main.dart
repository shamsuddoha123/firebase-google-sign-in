import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ggl_sign_in/wrapper.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Google Sign-In (required in v7+)
  final googleSignIn = GoogleSignIn.instance;
  await googleSignIn.initialize(
    clientId: '5795122474-bscfm36eb5tg0bfnnd9evqkvn3mmctle.apps.googleusercontent.com',
  );

  // Listen to authentication events and sign into Firebase
  googleSignIn.authenticationEvents.listen((event) async {
    switch (event) {
      case GoogleSignInAuthenticationEventSignIn():
        final idToken = event.user.authentication.idToken;
        final credential = GoogleAuthProvider.credential(idToken: idToken);
        await FirebaseAuth.instance.signInWithCredential(credential);
      case GoogleSignInAuthenticationEventSignOut():
        await FirebaseAuth.instance.signOut();
    }
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),      ),
      home: Wrapper(),
    );
  }
}
