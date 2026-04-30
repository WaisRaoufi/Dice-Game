import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.cyan.shade800,
        appBar: AppBar(
          title: Text('Dice'),
          backgroundColor: Colors.cyan.shade900,
        ),
        body: DicePage(),
      ),
    );
  }
}

class DicePage extends StatefulWidget {
  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  var liftDiceImg = 3;
  var rightDiceImg = 1;

  void diceClick() {
    setState(() {
      liftDiceImg = Random().nextInt(6) + 1;
      rightDiceImg = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                diceClick();
              },
              child: Image.asset('images/Dice$liftDiceImg.png'),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                diceClick();
              },
              child: Image.asset('images/Dice$rightDiceImg.png'),
            ),
          ),
        ],
      ),
    );
  }
}
