import 'package:flutter/material.dart';
import 'package:sohibm4b/top8/sakizu_bir.dart';
class Topp9 extends StatefulWidget {
  const Topp9({super.key});

  @override
  State<Topp9> createState() => _Top9State();
}

class _Top9State extends State<Topp9> {
  int isSelectedIndex = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(title: Text("9 sahifa Aylaba",style: TextStyle(fontSize: 24,color: Colors.deepOrangeAccent,fontWeight: FontWeight.bold),),backgroundColor: Colors.greenAccent,centerTitle: true,),
      body: Padding(
          padding: const EdgeInsets.all(24),
        child: ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index){
              return RadioListTile<int>(
                  groupValue: isSelectedIndex,
                  value: index,
                onChanged: (value) {
                    print(value);
                  setState(() {
                    isSelectedIndex = value!;
                  });
                },
                title: Text("Radio check",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22,color: Colors.white),),
                subtitle: Text("Aylanashandagi tanlov", style: TextStyle(fontSize: 18),),
                activeColor: Colors.yellowAccent,
              );
            },
        ),
      ),
    );
  }
}

