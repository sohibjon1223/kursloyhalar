import 'package:flutter/material.dart';

class t11 extends StatefulWidget{
  const t11({super.key});
  @override
  State<t11> createState() => _t11State();
}
class _t11State extends State<t11>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Fonts 11 sahifasi",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold,fontSize: 28),),backgroundColor: Colors.black,),
      body:const Padding(
          padding: EdgeInsets.all(10),
         child: Center(
           child: Image(
             image: AssetImage("assets/images/download.jpeg"),
           ),
        //     child: Text("data",
        //       style: TextStyle(color: Colors.blue,
        //           fontSize: 48,
        //           fontWeight: FontWeight.bold,
        //           fontFamily: "y26",
        //       ),
        //     ),
        ),
      ),
    );
  }
}