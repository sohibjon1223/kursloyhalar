import 'package:chat/pakage/chat_page.dart'; // Papka nomi 'pakage' bo'lsa to'g'ri, aks holda 'package' deb tekshiring
import 'package:chat/service/auth/auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Tizimdan chiqish funksiyasi
  void signOut() {
    final authService = Provider.of<AuthService>(context, listen: false);
    authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fonni biroz kulrang qilish dizaynni ochadi
      appBar: AppBar(
        title: const Text("Xabarlar", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
              onPressed: signOut,
              icon: const Icon(Icons.logout, color: Colors.white)
          )
        ],
      ),
      body: _buildUserList(),
    );
  }

  // Foydalanuvchilar oqimini eshituvchi vidjet
  Widget _buildUserList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text("Xatolik yuz berdi"));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Agar foydalanuvchilar bo'lmasa
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("Foydalanuvchilar topilmadi"));
        }

        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          children: snapshot.data!.docs
              .map<Widget>((doc) => _buildUserListItem(doc))
              .toList(),
        );
      },
    );
  }

  // Har bir foydalanuvchi uchun chiroyli qator (Card dizayni)
  Widget _buildUserListItem(DocumentSnapshot document) {
    Map<String, dynamic> data = document.data()! as Map<String, dynamic>;

    // O'zimizning emailimizni ro'yxatda ko'rsatmaymiz
    if (_auth.currentUser != null && _auth.currentUser!.email != data['email']) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue[100],
            child: Text(
              data['email'][0].toUpperCase(),
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
          title: Text(
            data['email'],
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: const Text("Xabar yuborish uchun bosing...", style: TextStyle(fontSize: 12)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatPage(
                  receiverUserEmail: data['email'],
                  receiverUserId: data['uid'],
                ),
              ),
            );
          },
        ),
      );
    } else {
      return const SizedBox.shrink(); // O'zimiz bo'lsak, hech narsa ko'rsatmaymiz
    }
  }
}