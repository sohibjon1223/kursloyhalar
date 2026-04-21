import 'package:flutter/material.dart';

class top0 extends StatelessWidget {
  const top0({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orangeAccent,
      appBar: AppBar(title: const Text("Sahifa o'rganish")),
      body: Center(
        child: Text("Sohib",style: TextStyle(color: Colors.greenAccent,fontSize: 48),),
      ),
    );
  }
}
