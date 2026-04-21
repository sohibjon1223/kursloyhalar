import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase initialize
  await Firebase.initializeApp();

  // Web uchun persistence o'chirish (ixtiyoriy)
  await FirebaseAuth.instance.setPersistence(Persistence.NONE);

  runApp(const MyApp());

  // authStateChanges listener
  FirebaseAuth.instance.authStateChanges().listen((User? user) {
    if (user == null) {
      print('authStateChanges: User is currently signed out!');
    } else {
      print('authStateChanges: User is signed in!');
    }
  });

  // idTokenChanges listener
  FirebaseAuth.instance.idTokenChanges().listen((User? user) {
    if (user == null) {
      print('idTokenChanges: User is currently signed out!');
    } else {
      print('idTokenChanges: User is signed in!');
    }
  });

  // userChanges listener
  FirebaseAuth.instance.userChanges().listen((User? user) {
    if (user == null) {
      print('userChanges: User is currently signed out!');
    } else {
      print('userChanges: User is signed in!');
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Auth Demo',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
      child: Image.network('https://www.google.com/search?sca_esv=458b599867fd176c&udm=2&fbs=ADc_l-YJJecv38tKRMUyjVQZ6iA-OOmhAvbEFoYm23uY9s6ikLcnCrcNdqfSVmOMh4tMOFqHxoFrtEwYtBy0hwp-VIShx_Cz3wFShePEBS1_ueiMaxaYrsomlr1D2gD4xoXBwjmKYtfO1iHQXtPls6ntEpJv_3MW4-VIsQQ0Xu98rBrnza72dtI&q=foto&sa=X&ved=2ahUKEwjpwNmxg7STAxWwHRAIHfcLEk8QtKgLegQIFRAB&biw=1366&bih=633&dpr=1#sv=CAMSVhoyKhBlLTJrZDQ3cU1uUUwxQU1NMg4ya2Q0N3FNblFMMUFNTToOdGVUem0xUzhPQk1yME0gBCocCgZtb3NhaWMSEGUtMmtkNDdxTW5RTDFBTU0YADABGAcgt4nWwwZKCBABGAEgASgB'),
      ),
    );
  }
}