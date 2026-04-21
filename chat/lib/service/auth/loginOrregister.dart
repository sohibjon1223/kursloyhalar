import 'package:chat/pakage/login_page.dart';
import 'package:flutter/material.dart';
import '../../pakage/resiter_page.dart';
class Loginorregister extends StatefulWidget {
  const Loginorregister({super.key});

  @override
  State<Loginorregister> createState() => _LoginorregisterState();
}

class _LoginorregisterState extends State<Loginorregister> {

  bool showLoginPage = true;

  void togglePage(){
    setState(() {
      showLoginPage =! showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(showLoginPage){
      return LoginPage(onTap: togglePage);
    }else{
      return ResiterPage(onTap: togglePage);
    }
  }
}
