// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   int counter = 0;
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("My App"), backgroundColor: Colors.blue),
//         body: Column(
//           children: [
//             Text("Hello World", style: TextStyle(fontSize: 30)),
//             Text("Counter Value is $counter", style: TextStyle(fontSize: 40)),
//             ElevatedButton(
//               onPressed: () {
//                 incrementCounter();
//               },
//               child: Text("+"),
//             ),
//             OutlinedButton(
//               onPressed: () {
//                 decrementCounter();
//               },
//               child: Text("-"),
//             ),
//             IconButton(
//               onPressed: () {
//                 resetCounter();
//               },
//               icon: Icon(Icons.delete, size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void incrementCounter() {
//     setState(() {
//       if(counter < 5){
//       counter++;
//       } else {
//         Text("Counter cannot be greater than 5");
//         // ignore: avoid_print
//         print("Counter cannot be greater than 5");

//       }
//     });
//   }

//   void decrementCounter() {
//     setState(() {
//       if(counter > 0){
//       counter--;
//       } else {
//         // Show a message indicating the counter cannot go below 0
//         // ignore: avoid_print
//         print("Counter cannot be less than 0");
//       }
//     });
//   }

//   void resetCounter() {
//     setState(() {
//       counter = 0;
//     });
//   }
// }

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'second.dart'; // make sure this exists
import 'fourth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:audioplayers/audioplayers.dart';


AudioPlayer myplayer = AudioPlayer();
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AdditionApp());
  }
}

class AdditionApp extends StatefulWidget {
  const AdditionApp({super.key});

  @override
  State<AdditionApp> createState() => _AdditionAppState();
}

class _AdditionAppState extends State<AdditionApp> {
  TextEditingController txt1 = TextEditingController();
  TextEditingController txt2 = TextEditingController();
  var msg = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Basic Addition App"),
        backgroundColor: Colors.cyan,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Sum App", style: TextStyle(fontSize: 24)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: txt1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Enter first number",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: txt2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Enter second number",
                ),
              ),
            ),
            ElevatedButton(onPressed: doSum, child: Text("Submit")),
            SizedBox(height: 20),
            Text(msg, style: TextStyle(fontSize: 20)),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondPage()),
                );
              },
              child: Text("Go to Second App"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FourthScreen()),
                );
              },
              child: Text("Go to Custom List Screen"),
            ),
            ElevatedButton(onPressed: (){
              Fluttertoast.showToast(
                    msg: "This is Center Short Toast",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.CENTER,
                    timeInSecForIosWeb: 1,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                    fontSize: 16.0
              );
            }, 
            child: Text("Show toast")
            ),
            ListTile(
              title: Text("Die With a smile"),
              onTap: () async {
                  await myplayer.play(AssetSource("assets/music/Die With A Smile.mp3"));
                  Fluttertoast.showToast(
                      msg: "Playing: Die With a smile",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.CENTER,
                      timeInSecForIosWeb: 1,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0
                  );
              },
              leading: CircleAvatar(
                backgroundImage: AssetImage("assets/images/c++.png"),
              ),
              subtitle: Text("Song by Lady Gaga and Bruno Mars"),
              trailing: Icon(Icons.music_note, color: Colors.pinkAccent, size: 30,),
            )
            
          ],
        ),
      ),
    );
  }

  void doSum() {
    try {
      var no1 = int.parse(txt1.text);
      var no2 = int.parse(txt2.text);
      var c = no1 + no2;
      print("Sum is $c");
      setState(() {
        msg = "Sum is $c";
      });
    } catch (e) {
      setState(() {
        msg = "Please enter valid numbers";
      });
    }
  }
}

// import 'package:flutter/material.dart';

// void main() {
//   runApp(myApp());
// }

// class myApp extends StatefulWidget {
//   const myApp({super.key});

//   @override
//   State<myApp> createState() => _myAppState();
// }

// class _myAppState extends State<myApp> {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar:AppBar(
//           title: Text("My App"),
//           backgroundColor: Colors.cyan,
//         )
//       )
//     );
//   }
// }
