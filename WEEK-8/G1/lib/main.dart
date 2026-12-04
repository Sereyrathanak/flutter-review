import 'package:flutter/material.dart';

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class ScoreCounter extends StatelessWidget {
  const ScoreCounter({super.key, required this.max});

  final int max;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.remove),
          ),
          Text(
            "0 / $max",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: Text(
            "W8 - Stateful Widgets",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            ScoreCounter(max: 10),
            ScoreCounter(max: 8),
            ScoreCounter(max: 20),
          ],
        ),
      ),
    ),
  );
}
