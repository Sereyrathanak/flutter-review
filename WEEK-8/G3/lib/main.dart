import 'package:flutter/material.dart';

enum TaskStatus { todo, inProgress, done }

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class TaskTile extends StatefulWidget {
  const TaskTile({super.key, required this.title});

  final String title;

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {

  TaskStatus status = TaskStatus.todo; 

  void nextTask(){
    setState(() {
      switch(status){
        case TaskStatus.todo: 
        status = TaskStatus.inProgress;

        case TaskStatus.inProgress:
        status = TaskStatus.done; 

        case TaskStatus.done:
        status = TaskStatus.todo; 
      }
    });
  }

  IconData get icon{
    switch (status){
      case TaskStatus.todo:
      return Icons.check_box_outline_blank; 
      
      case TaskStatus.inProgress:
      return Icons.indeterminate_check_box; 

      case TaskStatus.done: 
      return Icons.check_box; 
    }
  }

  Color get titleColor{
    switch (status){
      case TaskStatus.todo:
      return Colors.black; 
      
      case TaskStatus.inProgress:
      return Colors.orange; 

      case TaskStatus.done: 
      return Colors.grey; 
    }
  }

 TextDecoration get titleDecoration =>
    status == TaskStatus.done ? TextDecoration.lineThrough : TextDecoration.none;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> nextTask(),
      child: Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              widget.title,
              style: TextStyle(
                fontSize: 18,
                color: titleColor,
                decoration: titleDecoration,
              ),
            ),
          ),
        ],
      ),
      )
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
