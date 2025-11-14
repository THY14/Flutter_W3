import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HomeApp()));
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Custom Buttons'),
          backgroundColor: Colors.tealAccent,
        ),
        body: Container(
          margin: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 15,
            children: [
              CustomButtons(
                label: 'Submit',
                icon: Icons.check,
                iconleft: true,
                buttonType: ButtonType.pramary,
              ),
              CustomButtons(
                label: 'Time',
                icon: Icons.timelapse,
                iconleft: false,
                buttonType: ButtonType.secondary,
              ),
              CustomButtons(
                label: 'Account',
                icon: Icons.account_tree,
                iconleft: false,
                buttonType: ButtonType.disabled,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ButtonType { pramary, secondary, disabled }

class CustomButtons extends StatelessWidget {
  final String label;
  final IconData icon;
  final ButtonType buttonType;
  final bool iconleft;

  const CustomButtons({
    super.key,
    required this.label,
    required this.icon,
    this.iconleft = true,
    this.buttonType = ButtonType.pramary,
  });

  @override
  Widget build(BuildContext context) {
    Color buttonColor;
    switch (buttonType) {
      case ButtonType.pramary:
        buttonColor = Colors.blue;
        break;
      case ButtonType.secondary:
        buttonColor = Colors.green;
        break;
      case ButtonType.disabled:
        buttonColor = Colors.grey;
        break;
    }
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        fixedSize: Size.fromWidth(700),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          if (iconleft) Icon(icon, color: Colors.white, size: 20),
          Text(label, style: TextStyle(color: Colors.white)),
          if (!iconleft) Icon(icon, color: Colors.white, size: 20),
        ],
      ),
    );
  }
}