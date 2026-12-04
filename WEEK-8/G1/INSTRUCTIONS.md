# W8 - Test (G1) – Stateful Widget `ScoreCounter`

**Duration: 40 minutes**

## Your task

The starter code (`lib/main.dart`) contains a `ScoreCounter` widget written as a **`StatelessWidget`**. It already displays the complete UI, but nothing happens when the buttons are pressed.

Convert `ScoreCounter` into a **`StatefulWidget`** and implement the behaviour described below.

## Score counter

A `ScoreCounter` shows a **–** button, the text `score / max`, and a **+** button:

```
 ___________________________________
|                                   |
|   –          3 / 10          +    |
|___________________________________|
```

When the app starts, every counter shows `0 / max` in red:

![ScoreCounter – initial state](images/score-counter-initial.svg)

Example after a few clicks (`2 / 10` red, `3 / 8` yellow, `20 / 20` green):

![ScoreCounter – after some clicks](images/score-counter-example.svg)

## Parameter

| Parameter | Type | Required |
|---|---|---|
| `max` | `int` | Yes |

## State

| State | Type | Initial value |
|---|---|---|
| `score` | `int` | `0` |

## Behaviour

1. Pressing **+** increases the score by 1.
2. Pressing **–** decreases the score by 1.
3. The score can **never go above `max`** and can **never go below `0`**.
4. The text shows the current score and the max, e.g. `3 / 10`.
5. The text color depends on the score:

| Score | Text color |
|---|---|
| `score < max / 4` | red |
| `max / 4 <= score < max / 2` | yellow (`Colors.amber`) |
| `score >= max / 2` | green |

Example with `max = 8`: scores 0–1 are red, scores 2–3 are yellow, scores 4–8 are green.

## Main screen

The main screen is already provided: it shows three counters (`max` 10, 8 and 20). Keep it. Each counter must keep **its own** score.

## Useful reminders

```dart
Colors.red
Colors.amber
Colors.green
```
