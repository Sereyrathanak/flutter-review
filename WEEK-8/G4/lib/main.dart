import 'package:flutter/material.dart';

const int maxStars = 4;

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.title});

  final String title;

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
            child: Text(title, style: TextStyle(fontSize: 18)),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.remove),
          ),
          Icon(Icons.star_border, color: Colors.grey),
          Icon(Icons.star_border, color: Colors.grey),
          Icon(Icons.star_border, color: Colors.grey),
          Icon(Icons.star_border, color: Colors.grey),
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
            StarRating(title: "Food"),
            StarRating(title: "Service"),
            StarRating(title: "Price"),
          ],
        ),
      ),
    ),
  );
}
