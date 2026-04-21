import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
  class AuthService extends ChangeNotifier{
    final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
    //instesn of firestore
    final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;


    //user login
  Future<UserCredential> signInWithEmailandPassword(
      String email, String password) async {
    try{UserCredential userCredential =
          await _firebaseAuth.signInWithEmailAndPassword(
              email: email,
              password: password,
          );
    _firebaseFirestore.collection('users').doc(userCredential.user!.uid).set({
      'uid': userCredential.user!.uid,
      'email': email,
    }, SetOptions(merge: true));

      return userCredential;
    }
    on FirebaseAuthException catch (e){
      throw Exception(e.code);
    }
  }
  //add user
  Future<UserCredential> signUpWithEmailandPassword(String email, String password) async{
    try{
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );
      //user rol.e
      _firebaseFirestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
      });
      return userCredential;

    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  ///log uot
  Future<void> signOut() async {
    return await FirebaseAuth.instance.signOut();
  }
  }