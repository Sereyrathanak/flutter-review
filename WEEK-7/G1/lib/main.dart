import 'package:flutter/material.dart';

enum Member {
  alex(name: "Alex", imagePath: 'assets/avatars/Alex.png'),
  daniel(name: "Daniel", imagePath: 'assets/avatars/Daniel.png'),
  ethan(name: "Ethan", imagePath: 'assets/avatars/Ethan.png'),
  jacob(name: "Jacob", imagePath: 'assets/avatars/Jacob.png'),
  noah(name: "Noah", imagePath: 'assets/avatars/Noah.png'),
  mia(name: "Mia", imagePath: 'assets/avatars/Mia.png');

  const Member({required this.name, required this.imagePath});

  final String name;
  final String imagePath;
}


//
//  Create your stateless widget MemberCard here
//
//

class MemberCard extends StatelessWidget {
  const MemberCard({super.key, required this.member, this.isSelected = false});

  final Member member;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue[300] : Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(member.imagePath),
          ),
          const SizedBox(width: 30),
          Text(member.name),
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
            "EX-2 - Stateless Widgets",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: ListView(
          // REMOVE THIS CODE AND REPLACE WITH YOUR OWN CODE
          // We give here an example of CircleAvatar usage (with an image path)
          children: const [
            MemberCard(member: Member.alex),
            MemberCard(member: Member.jacob, isSelected: true),
            MemberCard(member: Member.daniel),
            MemberCard(member: Member.mia),
            MemberCard(member: Member.noah, isSelected: true),
            MemberCard(member: Member.ethan),
          ],
        ),
      ),
    ),
  );
}
