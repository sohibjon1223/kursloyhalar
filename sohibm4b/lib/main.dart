
import 'package:flutter/material.dart';
import 'package:sohibm4b/Top1/bir_bir.dart';
import 'package:sohibm4b/t11/onbit.dart';
import 'package:sohibm4b/top10/t10.dart';
import 'package:sohibm4b/top2/Ikki_bir.dart';
import 'package:sohibm4b/top2/ikki_ikki.dart';
import 'package:sohibm4b/top3/uch.dart';
import 'package:sohibm4b/top4/tort_bir.dart';
import 'package:sohibm4b/top5/besh_bir.dart';
import 'package:sohibm4b/top5/besk_ikki.dart';
import 'package:sohibm4b/top7/yeti_bir.dart';
import 'package:sohibm4b/top8/ki.dart';
import 'package:sohibm4b/top8/sakizu_bir.dart';
import 'package:sohibm4b/top9/t9.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
int index = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> sceen = [
      // Ui1(),
      // Top1(),
      // top2(),
      // Top4(),
      // top5(),
      // top6(),
      // top7(),
      // Top9(),
      // // top0(),
      //Topp9(),
      //t10(),
      t11(),
    ];
    return Scaffold(
      body: sceen[index],
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            if(index + 1 < sceen.length){
              index++;
              setState(() {});
            }
          },
          child: Icon(Icons.next_plan),
      ),
    );
  }
}
