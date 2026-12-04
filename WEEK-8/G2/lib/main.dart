import 'package:flutter/material.dart';

class Goal {
  const Goal({required this.title, required this.target});

  final String title;
  final int target;
}

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class GoalCounter extends StatelessWidget {
  const GoalCounter({super.key, required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(goal.title, style: TextStyle(fontSize: 18)),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.remove),
          ),
          Text(
            "0 / ${goal.target}",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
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
            GoalCounter(goal: Goal(title: "Drink water", target: 8)),
            GoalCounter(goal: Goal(title: "Read a book", target: 3)),
            GoalCounter(goal: Goal(title: "Run (km)", target: 5)),
          ],
        ),
      ),
    ),
  );
}
