import 'package:flutter/material.dart';

class top6 extends StatelessWidget {
  const top6({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sahifa 6 icon")),
      // body: const Padding(
      //     padding: EdgeInsets.all(24),
      //     child: Center(
      //       child: Icon(Icons.delete_forever,
      //       size: 48,
      //       ),
      //     ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: IconButton(
            onPressed: () {
              print("On the click");
            },
            icon: const Icon(Icons.add, size: 100,color: Colors.deepOrange,),
          ),
        ),
      ),
    );
  }
}
