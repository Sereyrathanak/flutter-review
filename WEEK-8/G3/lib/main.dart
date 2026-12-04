import 'package:flutter/material.dart';

enum TaskStatus { todo, inProgress, done }

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.check_box_outline_blank),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                decoration: TextDecoration.none,
              ),
            ),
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
            TaskTile(title: "Finish homework"),
            TaskTile(title: "Buy groceries"),
            TaskTile(title: "Call grandma"),
          ],
        ),
      ),
    ),
  );
}
