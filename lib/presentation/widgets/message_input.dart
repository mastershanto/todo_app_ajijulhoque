import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MessageInput extends StatefulWidget {
  @override
  _MessageInputState createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final controller = TextEditingController();

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    FirebaseFirestore.instance.collection('messages').add({
      'text': controller.text,
      'createdAt': Timestamp.now(),
      'userId': FirebaseAuth.instance.currentUser?.uid,
    });
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(child: TextField(controller: controller)),
          IconButton(onPressed: sendMessage, icon: Icon(Icons.send)),
        ],
      ),
    );
  }
}
