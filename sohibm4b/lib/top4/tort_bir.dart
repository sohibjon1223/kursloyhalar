import 'package:flutter/material.dart';

class Top4 extends StatelessWidget {
  const Top4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("4 sahifa"),
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,//joylashu
          crossAxisSpacing: 10,//yonlarda joy surish
          mainAxisSpacing: 10,//tpa va past joy surish
          childAspectRatio: 2,//
        ),
        itemCount: 11,
        itemBuilder: (context, index) {
          return Card(
            child: Center(
              child: Text("item ${index+1}"),
            ),
          );
        },
      ),
    );
  }
}
