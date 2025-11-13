import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Color getButtonColor(String type) {
    if (type == 'primary') return Colors.blue;
    if (type == 'secondary') return Colors.green;
    return Colors.grey;
  }

  Widget customButton(String label, IconData icon, String type, {bool iconRight = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: getButtonColor(type),
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: iconRight
            ? [
                Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(width: 8),
                Icon(icon, color: Colors.white),
              ]
            : [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
              ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Custom Button ")),
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(100),
            color: Colors.pink[50],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                customButton("Primary", Icons.thumb_up, 'primary'),
                customButton("Secondary", Icons.favorite, 'secondary', iconRight: true),
                customButton("Disabled", Icons.block, 'disabled'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
