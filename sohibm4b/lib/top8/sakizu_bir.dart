import 'package:flutter/material.dart';

class Top9 extends StatefulWidget {
  const Top9({super.key});

  @override
  State<Top9> createState() => _Top9State();
}

class _Top9State extends State<Top9> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text("Sahifa 8 checkbox"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CheckboxListTile(
              tileColor: Colors.yellowAccent,
              activeColor: Colors.blue,
              checkColor: Colors.white,

              value: isSelected,
              title: Text("tanlov", style: TextStyle(fontSize: 22,)),
              subtitle: Text("bosing",style: TextStyle(color: Colors.brown),),
              onChanged: (value) {
                setState(() {
                  isSelected = value ?? false;
                });
              },
            ),

            CheckboxListTile(
              tileColor: Colors.greenAccent,
              activeColor: Colors.black,
              checkColor: Colors.white,

              value: isSelected,
              title: Text("tanlov", style: TextStyle(fontSize: 22,)),
              subtitle: Text("bosing",style: TextStyle(color: Colors.brown),),
              onChanged: (value) {
                setState(() {
                  isSelected = value ?? false;
                });
              },
            ),

            CheckboxListTile.adaptive(
              tileColor: Colors.deepPurpleAccent,
              activeColor: Colors.yellow,
              checkColor: Colors.black,

              value: isSelected,
              title: Text("tanlov", style: TextStyle(fontSize: 22,)),
              subtitle: Text("bosing",style: TextStyle(color: Colors.brown),),
              onChanged: (value) {
                setState(() {
                  isSelected = value ?? false;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
