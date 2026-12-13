# Abstract Class vs Mixin in Dart & Flutter

A super simple, beginner-friendly example showing the real difference between an **Abstract Class** and a **Mixin** in Dart and Flutter.

## The 10-Second Rule

- **Abstract Class (`extends`)** = **"What a thing IS"** (a parent blueprint).
  - You can only `extend` **one** parent class.
  - Can have a constructor (e.g., `Animal(this.name)`).
- **Mixin (`with`)** = **"Extra skills a class HAS"** (plug-and-play abilities).
  - You can add **multiple** mixins (`with Swimmer, Flyer`).
  - Cannot have constructors.
  - Can be reused on completely unrelated classes (both `Duck` and `Airplane` can use `Flyer`!).

| | Abstract Class (`extends`) | Mixin (`with`) |
|---|---|---|
| Meaning | IS-A (parent -> child) | CAN-DO (reusable skill) |
| How many? | Only 1 | Many |
| Constructor? | Yes | No |
| Flutter example | `StatelessWidget`, `StatefulWidget` | `SingleTickerProviderStateMixin`, `AutomaticKeepAliveClientMixin` |

## Files in This Repo

- [`lib/abstract_class_example.dart`](lib/abstract_class_example.dart) — `Animal`, `Dog`, `Cat`
- [`lib/mixin_example.dart`](lib/mixin_example.dart) — `Swimmer`, `Flyer`, `Duck`, `Airplane`
- [`examples/flutter_screen_mixin_example.dart`](examples/flutter_screen_mixin_example.dart) — Simple Flutter `ScreenHelperMixin` (`isLoading` + `showMessage`)
- [`bin/main.dart`](bin/main.dart) — Run everything in the terminal

## How to Run

```bash
dart pub get
dart run bin/main.dart
```
