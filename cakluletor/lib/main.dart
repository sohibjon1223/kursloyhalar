import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Kalkulyator(),
  ));
}

class Kalkulyator extends StatefulWidget {
  const Kalkulyator({super.key});

  @override
  State<Kalkulyator> createState() => _KalkulyatorState();
}

class _KalkulyatorState extends State<Kalkulyator> {
  ///
  String natija = "0";
  String birinchiSon= "";
  String amal = "";
  //
  void raqamBosildi(String raqam){
    setState(() {
      if(natija == "0"){
        natija = raqam;
      }else {
        natija = natija + raqam;
      }
    });
  }
//
  void amalBosildi(String belgi){
    setState(() {
      birinchiSon = natija;
      amal = belgi;
      natija = "0";
    });
  }
//
  void tengBoslidi(){
    setState(() {
      double a = double.parse(birinchiSon);
      double b = double.parse(natija);
      if(amal == "+") natija = (a+b).toString();
      if(amal == "-") natija = (a-b).toString();
      if(amal == "*") natija = (a*b).toString();
      if(amal == "/") natija = (a/b).toString();
    });
  }
//
  void tozalsah(){
    setState(() {
      natija = "0";
      birinchiSon = "";
      amal = "";
    });
  }
//
  Widget tugma (String text, Color rang, VoidCallback bosildi){
    return ElevatedButton(
      onPressed: bosildi,
      style: ElevatedButton.styleFrom(
        backgroundColor: rang,
        minimumSize: Size(70, 70),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(text,
        style: TextStyle(fontSize: 24, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalulater"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          Container(
            height: 150,
            width: double.infinity,
            color: Colors.black,
            alignment: Alignment.bottomRight,
            padding: EdgeInsets.all(20),
            child: Text(natija,
              style: TextStyle(fontSize: 26,color: Colors.white),
            ),
          ),
          SizedBox(height: 150,),
          Padding(padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    tugma("7", Colors.blueGrey, () => raqamBosildi("7"),),
                    SizedBox(width: 10,),
                    tugma("8", Colors.blueGrey, () => raqamBosildi("8"),),
                    SizedBox(width: 10,),
                    tugma("9", Colors.blueGrey, () => raqamBosildi("9"),),
                    SizedBox(width: 10,),
                    tugma("/", Colors.orangeAccent, () => amalBosildi("/"),),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    tugma("4", Colors.blueGrey, () => raqamBosildi("4"),),
                    SizedBox(width: 10,),
                    tugma("5", Colors.blueGrey, () => raqamBosildi("5"),),
                    SizedBox(width: 10,),
                    tugma("6", Colors.blueGrey, () => raqamBosildi("6"),),
                    SizedBox(width: 10,),
                    tugma("*", Colors.orangeAccent, () => amalBosildi("*"),),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    tugma("1", Colors.blueGrey, () => raqamBosildi("1"),),
                    SizedBox(width: 10,),
                    tugma("2", Colors.blueGrey, () => raqamBosildi("2"),),
                    SizedBox(width: 10,),
                    tugma("3", Colors.blueGrey, () => raqamBosildi("3"),),
                    SizedBox(width: 10,),
                    tugma("+", Colors.orangeAccent, () => amalBosildi("+"),),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    tugma("0", Colors.blueGrey, () => raqamBosildi("0"),),
                    SizedBox(width: 10,),
                    tugma("C", Colors.red, () => tozalsah(),),
                    SizedBox(width: 10,),
                    tugma("=", Colors.green, () => tengBoslidi(),),
                    SizedBox(width: 10,),
                    tugma("-", Colors.orangeAccent, () => amalBosildi("-"),),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
