import 'dart:math';
import 'package:material_ui/material_ui.dart';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'direction.dart';

class Joypad extends StatefulWidget {
  final ValueChanged<Direction>? onDirectionChanged;
  final ValueChanged<Offset>? onInputChanged;

  const Joypad({super.key, this.onDirectionChanged, this.onInputChanged});

  @override
  JoypadState createState() => JoypadState();
}

class JoypadState extends State<Joypad> {
  static const double _radius = 30;
  static const double _deadZone = 15;
  Direction direction = Direction.none;
  Offset delta = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: 120,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(60),
        ),
        child: GestureDetector(
          onPanDown: onDragDown,
          onPanUpdate: onDragUpdate,
          onPanEnd: onDragEnd,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0x88ffffff),
              borderRadius: BorderRadius.circular(60),
            ),
            child: Center(
              child: Transform.translate(
                offset: delta,
                child: SizedBox(
                  height: 60,
                  width: 60,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xccffffff),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void updateDelta(Offset newDelta) {
    final newDirection = getDirectionFromOffset(newDelta);
 
    if (newDirection != direction) {
      direction = newDirection;
      widget.onDirectionChanged?.call(direction);
    }
    widget.onInputChanged?.call(_toInput(newDelta, newDirection));
 
    setState(() {
      delta = newDelta;
    });
  }

  Offset _toInput(Offset d, Direction dir) {
    if (dir == Direction.none) return Offset.zero;
    final strength = ((d.distance - _deadZone) / (_radius - _deadZone)).clamp(0.0, 1.0);
    return Offset.fromDirection(d.direction, strength);
  }

  Direction getDirectionFromOffset(Offset offset) {
    final dx = offset.dx;
    final dy = offset.dy;
    if (dx > 15 && dy > 15) {
      return Direction.downRight;
    } else if (dx < -15 && dy > 15) {
      return Direction.downLeft;
    } else if (dx > 15 && dy < -15) {
      return Direction.upRight;
    } else if (dx < -15 && dy < -15) {
      return Direction.upLeft;
    } else if (dx > 15) {
      return Direction.right;
    } else if (dx < -15) {
      return Direction.left;
    } else if (dy > 15) {
      return Direction.down;
    } else if (offset.dy < -15) {
      return Direction.up;
    }
    return Direction.none;
  }

  void onDragDown(DragDownDetails d) {
    calculateDelta(d.localPosition);
  }

  void onDragUpdate(DragUpdateDetails d) {
    calculateDelta(d.localPosition);
  }

  void onDragEnd(DragEndDetails d) {
    updateDelta(Offset.zero);
  }

  void calculateDelta(Offset offset) {
    final newDelta = offset - const Offset(60, 60);
    updateDelta(
      Offset.fromDirection(
        newDelta.direction,
        min(30, newDelta.distance),
      ),
    );
  }
}
