import 'package:chat/model/message.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService extends ChangeNotifier{

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  //send message
  Future<void> sendMessage(String receiverId, String message) async {
final String currentUserId = _firebaseAuth.currentUser!.uid;
final String currentUserEmail = _firebaseAuth.currentUser!.email.toString();
final Timestamp timestamp = Timestamp.now();

//newm mssm
  Message newMessage = Message(
    senderId: currentUserId,
    senderEmail: currentUserEmail,
    receiverId: receiverId,
    message: message,
    timestamp: timestamp.toString(),
  );
  //chat room
  List<String> ids = [receiverId, currentUserId];
  ids.sort();
  String chatRoomId = ids.join("_");
  await _firestore.collection('chat_rooms')
    .doc(chatRoomId)
    .collection('messages')
    .add(newMessage.toMap());
  }

  //get masseaga
Stream<QuerySnapshot> getMessages(String userId, String otherUserId){
  List<String> ids = [userId, otherUserId];
  ids.sort();
  String chatRoomId = ids.join("_");
  return _firestore
      .collection('chat_rooms')
      .doc(chatRoomId)
      .collection('messages')
      .orderBy('timestamp', descending: false)
      .snapshots();
}
}