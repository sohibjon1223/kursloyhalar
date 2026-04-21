import 'package:flutter/material.dart';

class Top1 extends StatelessWidget{
  const Top1({super.key});
  @override
  Widget build(BuildContext context){
    return DefaultTabController(
      length: 2,
      child: Scaffold(
      appBar: AppBar(
        title: const Text("Tab Bar"),
        bottom: const TabBar(
          tabs: [
            Tab(text: "1"),
            Tab(text: "2"),
        ],
        ),
        ),
        body: const TabBarView(
            children: [
              Center(child: Text("1"),),
              Center(child: Text("2"),),
            ],
        ),
      ),
    );
  }
}
