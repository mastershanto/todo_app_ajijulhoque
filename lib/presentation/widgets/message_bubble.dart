import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MessageBubbleList extends StatelessWidget {
  const MessageBubbleList({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('messages')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (ctx, snapshot) {
        if (!snapshot.hasData) return CircularProgressIndicator();
        final messages = snapshot.data!.docs;

        return ListView.builder(
          reverse: true,
          itemCount: messages.length,
          itemBuilder: (ctx, index) {
            final msg = messages[index];
            return ListTile(
              tileColor: Colors.amber,
              title: Text(msg['text']),
              subtitle: Text(msg['userId']),
            );
          },
        );
      },
    );
  }
}
