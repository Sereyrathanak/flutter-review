// Problem: the Like button must add 1 like, but this widget can't change.
//          Make it stateful, by hand (no Ctrl/Cmd+.).
// Fix:
//
// Stateful = something on this screen changes while it is shown.
//
// The fields stay in the widget. In the State, read them with widget.
//   title  ->  widget.title
//
// A value that changes: a variable in the State,
// changed inside setState(() { ... }).

import 'package:flutter/material.dart';

class LikeCounter extends StatelessWidget {
  const LikeCounter({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$label: $likes likes'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              likes++;
            });
          },
          child: const Text('Like'),
        ),
      ],
    );
  }
}
