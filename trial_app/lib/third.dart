import 'package:flutter/material.dart';
class ThirdPage extends StatefulWidget {
  
  const ThirdPage({super.key});
  

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  var mylist = [
    "Java",
    "Python",
    "JavaScript",
    "C++",
    "C#"
  ];
  var image=[
    "java.png",
    "python.jpeg",
    "javascript.png",
    "c++.png",
    "logo.jpg"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Third Screen"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: ListView.builder(
        itemCount: mylist.length,
        itemBuilder: (context,index){
          return Card(
            child: ListTile(
              title: Text(mylist[index]),
              subtitle: Text("Subtitle for ${mylist[index]}"),
              leading: Image.asset("assets/images/${image[index]}"),
              onTap: () {
                print("onTap");
              },
              onLongPress: () {
                print("onLongPress");
              },
              trailing: Icon(Icons.arrow_forward_ios_rounded),

            ),
          );
        }
      )
    );
  }
}