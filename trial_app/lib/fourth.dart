import 'package:flutter/material.dart';

class FourthScreen extends StatelessWidget {
  final List<Map<String, String>> items = [
    {'number': '1', 'label': 'One'},
    {'number': '2', 'label': 'Two'},
    {'number': '3', 'label': 'Three'},
    {'number': '4', 'label': 'Four'},
    {'number': '5', 'label': 'Five'},
    {'number': '6', 'label': 'Six'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text(
          'Custom Array Adapter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green[700],
                child: Icon(Icons.link, color: Colors.white),
              ),
              title: Text(
                items[index]['number']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                items[index]['label']!,
                style: const TextStyle(fontSize: 16),
              ),
              trailing: Icon(Icons.chevron_right, color: Colors.grey[700]),
            ),
          );
        },
      ),
    );
  }
}
