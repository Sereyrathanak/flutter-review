import 'package:flutter/material.dart';

const int maxStars = 4;

//
//  TODO: convert this StatelessWidget into a StatefulWidget
//        and implement the behaviour described in INSTRUCTIONS.md
//
class StarRating extends StatefulWidget {
  const StarRating({super.key, required this.title});

  final String title;

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {

  int stars = 0; 

  void increase(){
    if (stars < maxStars){
      setState(() {
        stars++; 
      });
    }
  }

  void decrease(){
    if (stars > 0){
      setState(() {
        stars--; 
      });
    }
  }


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
            child: Text(widget.title, style: TextStyle(fontSize: 18)),
          ),
          IconButton(
            onPressed: ()=> decrease(),
            icon: Icon(Icons.remove),
          ),
          

          for (int i=0; i< maxStars; i++)
            i< stars ?
            Icon(Icons.star, color: Colors.amber)  :    
            Icon(Icons.star_border, color: Colors.grey), 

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
            StarRating(title: "Food"),
            StarRating(title: "Service"),
            StarRating(title: "Price"),
          ],
        ),
      ),
    ),
  );
}
