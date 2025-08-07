import 'package:flutter/material.dart';
import 'third.dart';
class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Screen"),
        backgroundColor: Colors.orange,),
        body: Column(
          children: [
            Text("This is second page", style: TextStyle(fontSize: 30),),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdPage()));
            }, child: Text("Third Page"))
          ],
        ),
    );
  }
}