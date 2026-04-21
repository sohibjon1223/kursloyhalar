import 'package:chat/main.dart';
import 'package:chat/pakage/home_page.dart';
import 'package:chat/service/auth/loginOrregister.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot){
        if(snapshot.hasData){
          return const HomePage();
        }else{
          return const Loginorregister();
        }
          },
            ),
    );
  }
}
