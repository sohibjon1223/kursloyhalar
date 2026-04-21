import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:chat/firebase_options.dart';
import 'package:chat/pakage/login_page.dart';
import 'package:chat/pakage/resiter_page.dart';
import 'package:chat/service/auth/auth_gate.dart';
import 'package:chat/service/auth/auth_service.dart';
import 'package:chat/service/auth/loginOrregister.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(
      create: (context) => AuthService(),
      child: Myapp(),
    )
  );
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  AuthGate(),
    );
  }
}
