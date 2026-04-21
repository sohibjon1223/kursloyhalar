import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  const ChatBubble({Key? key, required this.message}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.indigo[200],
      ),
      child: Text(
        message,
        style: const TextStyle(fontSize: 18,color: Colors.white),
      ),
    );
  }
}
