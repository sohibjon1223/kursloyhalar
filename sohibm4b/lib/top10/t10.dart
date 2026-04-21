import 'package:flutter/material.dart';

class t10 extends StatefulWidget{
  const t10 ({super.key});
  @override
  State<t10> createState() => _t10State();
}
class _t10State extends State<t10>{
  TextEditingController _controller = TextEditingController();
  String displayText = "";
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Dastur uchun kirish sahifasi",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.yellow),),backgroundColor: Colors.brown,centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
            child: Container(
              height: 350,
              width: 350,
              color: Colors.brown,
              padding: EdgeInsets.all(10),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Login",style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold,color: Colors.white),),
                    SizedBox(height: 20),
                    TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        labelText: "Ism yoki Familya",
                        labelStyle: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.bold),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.black,
                          ),
                        ),
                        hintText: "Login kiriting",
                        fillColor: Colors.white54,
                        filled: true,
                      ),
                    ),
                    Text("Parol",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.white),),
                    SizedBox(height: 18),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Mant va Belgilarni",
                        labelStyle: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.bold),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        hintText: "Parol kirit",
                        fillColor: Colors.white54,
                        filled: true,
                      ),
                    ),
                    ElevatedButton(
                        onPressed: (){
                          setState(() {
                            displayText  = "Foydalanuvchi: ${_controller.text}";
                          });
                        },
                        child: Text("Login"),
                    ),
                    SizedBox(height: 8),
                    Text(
                      displayText,
                      style: TextStyle(fontSize: 10,color: Colors.white54),
                    ),
                  ],
                ),
              ),
          ),
        ),
      ),
    );
  }
}