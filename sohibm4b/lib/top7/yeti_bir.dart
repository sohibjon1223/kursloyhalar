import 'package:flutter/material.dart';

class top7 extends StatelessWidget {
  const top7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("7 sahifa title"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(48),
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return ListTile(
              tileColor: Colors.orangeAccent,
              title: const Text(
                "Apple",
                style: TextStyle(color: Colors.deepOrange),
              ),
              subtitle: const Text(
                "Apple kompaniyasi tishlangan olmani logo",
                style: TextStyle(color: Colors.green),
              ),
              leading: Text(
                "${index + 1}.",
                style: const TextStyle(color: Colors.black),
              ),
              trailing: IconButton(
                onPressed: () {
                  print("Iphone 17 max");
                },
                icon: const Icon(
                  Icons.apple_outlined,
                  color: Colors.blueGrey,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
