import 'package:chat/moponents/my_text_field.dart';
import 'package:chat/service/chat/chat_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../moponents/chat_bubble.dart';
class ChatPage extends StatefulWidget {
  final String receiverUserEmail;
  final String receiverUserId;

  const ChatPage({
    Key? key,
    required this.receiverUserEmail,
    required this.receiverUserId
}):super(key: key);

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageContoller = TextEditingController();
  final ChatService _chatService = ChatService();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  void sendMessage() async{
    if(_messageContoller.text.isNotEmpty){
      await _chatService.sendMessage(widget.receiverUserId, _messageContoller.text);
      _messageContoller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.receiverUserEmail),
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildMessageList(),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }
//list
  Widget _buildMessageList(){
    return StreamBuilder(stream: _chatService.getMessages(widget.receiverUserId, _firebaseAuth.currentUser!.uid),
        builder: (context, snapshot){
      if(snapshot.hasError){
        return Text("Erorr${snapshot.error}");
      }
      if(snapshot.connectionState == ConnectionState.waiting){
        return Text("data");
      }
      return ListView(
        children: snapshot.data!.docs
        .map((docment) => _buildMessageItem(docment))
        .toList(),
      );
        }
    );
  }


//message Item
  Widget _buildMessageItem(DocumentSnapshot docments){
    Map<String, dynamic> data = docments.data() as Map<String, dynamic>;
    var alignment = (data['senderId'] == _firebaseAuth.currentUser!.uid)
        ? Alignment.centerRight
        : Alignment.centerLeft;
    return Container(
      alignment: alignment,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: (data['senderId'] == _firebaseAuth.currentUser!.uid)
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
         mainAxisAlignment: (data['senderId'] == _firebaseAuth.currentUser!.uid)? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            Text(data['senderEmail']),
            SizedBox(height: 5,),
            ChatBubble(message: data['message']),
          ],
        ),
      ),
    );
  }


//send input
  Widget _buildMessageInput() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
              child: MyTextField(
                  controller: _messageContoller,
                  hintText: 'Enter message',
                  obscureText: false
              ),
          ),
          IconButton(
              onPressed: sendMessage,
              icon: Icon(Icons.arrow_upward,size: 40,),
          ),
        ],
      ),
    );
  }
}