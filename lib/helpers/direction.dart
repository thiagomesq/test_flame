import 'package:flame/components.dart';

enum Direction { up, down, left, right, upLeft, upRight, downLeft, downRight, none }

extension DirectionVector on Direction {
  Vector2 get vector => switch (this) {
        Direction.up => Vector2(0, -1),
        Direction.down => Vector2(0, 1),
        Direction.left => Vector2(-1, 0),
        Direction.right => Vector2(1, 0),
        Direction.upLeft => Vector2(-1, -1),
        Direction.upRight => Vector2(1, -1),
        Direction.downLeft => Vector2(-1, 1),
        Direction.downRight => Vector2(1, 1),
        Direction.none => Vector2.zero(),
      }..normalize();
}