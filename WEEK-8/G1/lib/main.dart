import 'package:flutter/material.dart';

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class ScoreCounter extends StatefulWidget {
  const ScoreCounter({super.key, required this.max});

  final int max;

  @override
  State<ScoreCounter> createState() => _ScoreCounterState();
}

class _ScoreCounterState extends State<ScoreCounter> {
  int score = 0; 

  void increase(){
    if (score < widget.max){
      setState(() {
        score++; 
      });
    }
  }

  void decrease(){
    if (score > 0){
      setState(() {
        score--; 
      });
    }
  }

  Color get scoreColor {
    if (score < widget.max / 4) {
      return Colors.red;
    } else if (score < widget.max / 2) {
      return Colors.amber;
    } else {
      return Colors.green;
    }
  }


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
            onPressed: () => decrease(),
            icon: Icon(Icons.remove),
          ),
          Text(
            "$score / ${widget.max}",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: scoreColor,
              
            ),
          ),
          IconButton(
            onPressed: () => increase(),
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
