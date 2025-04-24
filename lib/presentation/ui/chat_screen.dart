import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app_ajijulhoque/presentation/widgets/message_bubble.dart';
import 'package:todo_app_ajijulhoque/presentation/widgets/message_input.dart';

class ChatScreen extends StatelessWidget {
  final user = FirebaseAuth.instance.currentUser;

  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat')),
      body: Column(
        children: [
          Expanded(child: MessageBubbleList()),
          MessageInput(),
        ],
      ),
    );
  }
}
