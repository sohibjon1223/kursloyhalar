import 'package:chat/service/auth/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../moponents/my_button.dart';
import '../moponents/my_text_field.dart';

class ResiterPage extends StatefulWidget {
  final void Function()? onTap;
  const ResiterPage({Key? key, required this.onTap}):super(key: key);

  @override
  State<ResiterPage> createState() => _ResiterPageState();
}

class _ResiterPageState extends State<ResiterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
//log uot
  void signUp() async {
      if(passwordController.text != confirmPasswordController.text){
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Password do not match!"),
          ),
        );
        return;
      }
      //get auth service
    final authService = Provider.of<AuthService>(context, listen: false);
      try{
        await authService.signUpWithEmailandPassword(emailController.text, passwordController.text);
      }catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString(),
            ),
          ),
        );
      }

  }

  //body
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_add_alt_sharp,
                    size: 90,
                    color: Colors.blueAccent,
                  ),
                  SizedBox(height: 50,),
                  //
                  Text("O'zingiz uchun yangi profil oching",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 50,),
                  //email
                  MyTextField(controller: emailController,
                    hintText: "Email",
                    obscureText: false,
                  ),
                  //passwor frist
                  SizedBox(height: 25,),
                  MyTextField(controller: passwordController,
                    hintText: "yangi parol",
                    obscureText: true,
                  ),
                  //last password
                  SizedBox(height: 25,),
                  MyTextField(
                    controller: confirmPasswordController,
                    hintText: "Qayta kiriting",
                    obscureText: true,
                  ),
                  //button
                  SizedBox(height: 30,),
                  MyButton(
                    onTap: signUp,
                    text: "Profil ochish",
                  ),
                  //commet
                  SizedBox(height: 25,),
                  //reg
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Profilga! "),
                      const SizedBox(width: 4,),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: Text("qaytish",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
