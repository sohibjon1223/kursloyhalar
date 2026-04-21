import 'package:chat/moponents/my_button.dart';
import 'package:chat/moponents/my_text_field.dart';
import 'package:chat/service/auth/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  final void Function()? onTap;
  const LoginPage({Key? key, required this.onTap}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllerlar
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Yuklanish holatini tekshirish uchun (Loading indicator)
  bool isLoading = false;

  // Sign In funksiyasi
  void signIn() async {
    // Agar maydonlar bo'sh bo'lsa xabar berish
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Iltimos, barcha maydonlarni to'ldiring!")),
      );
      return;
    }

    final authService = Provider.of<AuthService>(context, listen: false);

    setState(() {
      isLoading = true; // Yuklanishni boshlash
    });

    try {
      await authService.signInWithEmailandPassword(
        emailController.text.trim(), // trim() bo'shliqlarni olib tashlaydi
        passwordController.text.trim(),
      );
    } catch (e) {
      // Xatolik xabarini chiroyliroq ko'rsatish
      String errorMessage = e.toString();
      if (errorMessage.contains('user-not-found')) {
        errorMessage = "Bunday foydalanuvchi topilmadi.";
      } else if (errorMessage.contains('wrong-password')) {
        errorMessage = "Parol noto'g'ri.";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(errorMessage),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false; // Yuklanishni to'xtatish
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Fon rangini yumshatish
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo qismi
                  const Icon(
                    Icons.apartment_sharp,
                    size: 100,
                    color: Colors.blueAccent,
                  ),

                  const SizedBox(height: 40),

                  // Salomlashish matni
                  Text(
                    "Xush kelibsiz!",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Sizni yana ko'rganimizdan xursandmiz",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Email input
                  MyTextField(
                    controller: emailController,
                    hintText: "Email manzilingiz",
                    obscureText: false,
                  ),

                  const SizedBox(height: 15),

                  // Password input
                  MyTextField(
                    controller: passwordController,
                    hintText: "Parolingiz",
                    obscureText: true,
                  ),

                  const SizedBox(height: 25),

                  // Sign In tugmasi yoki Loading
                  isLoading
                      ? const CircularProgressIndicator()
                      : MyButton(
                    onTap: signIn,
                    text: "Kirish",
                  ),

                  const SizedBox(height: 30),

                  // Registratsiya qismiga o'tish
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Hali a'zo emasmisiz?",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: const Text(
                          "Ro'yxatdan o'ting",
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