# W8 - Test (G3) – Stateful Widget `TaskTile`

**Duration: 40 minutes**

## Your task

The starter code (`lib/main.dart`) contains a `TaskTile` widget written as a **`StatelessWidget`**. It already displays the complete UI, but nothing happens when the tile is tapped.

Convert `TaskTile` into a **`StatefulWidget`** and implement the behaviour described below.

## Task tile

A `TaskTile` shows a check box icon and the task's title. A task has **3 possible statuses**, and each tap on the tile moves it to the next status:

```
 _____________________________________________
|                                             |
|  [ ]  Finish homework                       |   to do        (title black)
|_____________________________________________|
                      | tap
 _____________________v_______________________
|                                             |
|  [-]  Finish homework                       |   in progress  (title orange)
|_____________________________________________|
                      | tap
 _____________________v_______________________
|                                             |
|  [✓]  -Finish homework-                     |   done         (title grey, struck through)
|_____________________________________________|
                      | tap  -> back to "to do"
```

When the app starts, every task is **to do**:

![TaskTile – initial state](images/task-tile-initial.svg)

Example after tapping the first tile twice and the last tile once (`done`, `to do`, `in progress`):

![TaskTile – after some taps](images/task-tile-example.svg)

## Task status

The status is defined with an enum (provided in the starter code):

```dart
enum TaskStatus { todo, inProgress, done }
```

## Parameter

| Parameter | Type | Required |
|---|---|---|
| `title` | `String` | Yes |

## State

| State | Type | Initial value |
|---|---|---|
| `status` | `TaskStatus` | `TaskStatus.todo` |

## Behaviour

1. Tapping **anywhere on the tile** moves the task to the next status.
2. The order is: **to do → in progress → done → to do → …** (after `done`, the task goes back to `todo`).
3. The icon and the title depend on the status:

| Status | Icon | Title color | Title struck through |
|---|---|---|---|
| `todo` | `Icons.check_box_outline_blank` | black | no |
| `inProgress` | `Icons.indeterminate_check_box` | orange | no |
| `done` | `Icons.check_box` | grey | **yes** |

## Main screen

The main screen is already provided: it shows three tasks. Keep it. Each tile must keep **its own** status.

## Useful reminders

```dart
// Check box icons
Icon(Icons.check_box_outline_blank)   // to do        [ ]
Icon(Icons.indeterminate_check_box)   // in progress  [-]
Icon(Icons.check_box)                 // done         [✓]

// Make any widget tappable
GestureDetector(
  onTap: () { ... },
  child: ...,
)

// Struck-through text / normal text
TextStyle(decoration: TextDecoration.lineThrough)
TextStyle(decoration: TextDecoration.none)
```
