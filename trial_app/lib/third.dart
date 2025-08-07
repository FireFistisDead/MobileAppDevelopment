import 'package:flutter/material.dart';
class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Third Screen"),
        backgroundColor: const Color.fromARGB(255, 189, 7, 7),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Image.asset("assets/images/photo1.jpg"),
            title: Text("List Title"),
            subtitle: Text("THis is subtitle"),
            trailing: Icon(Icons.add_card_outlined),
            onTap: () {
              print("On tap");
            },
            onLongPress: () {
              print("On LongPress");
            },
          )
        ],
      )
    );
  }
}