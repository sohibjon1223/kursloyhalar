import 'package:flutter/material.dart';

class top5 extends StatelessWidget{
  const top5({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("sahifa 5"),
      ),
      body: Padding(
          padding: const EdgeInsetsGeometry.all(24),
      child: Center(
        child: SizedBox(
          height: 300,
          width: 300,
          child: Stack(
            children: [
              Container(
                height: 300,
                width: 300,
                color: Colors.pink,
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.orangeAccent,
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.black,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.brown,
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.red,
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.yellow,
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.redAccent,
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
