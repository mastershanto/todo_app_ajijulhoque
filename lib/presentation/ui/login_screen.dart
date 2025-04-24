import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app_ajijulhoque/presentation/ui/chat_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await FirebaseAuth.instance.signInAnonymously();
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => ChatScreen()));
          },
          child: Text("Login Anonymously"),
        ),
      ),
    );
  }
}
