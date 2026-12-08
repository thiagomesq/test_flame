import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/sprite.dart';
import '../helpers/direction.dart';
import 'world_collidable.dart';


 
class Player extends SpriteAnimationComponent with HasGameReference, CollisionCallbacks {
  final double _playerSpeed = 300.0;
  final double _animationSpeed = 0.15;
  final Vector2 input = Vector2.zero();
  late final SpriteAnimation _runDownAnimation;
  late final SpriteAnimation _runDownLeftAnimation;
  late final SpriteAnimation _runLeftAnimation;
  late final SpriteAnimation _runUpLeftAnimation;
  late final SpriteAnimation _runUpAnimation;
  late final SpriteAnimation _runUpRightAnimation;
  late final SpriteAnimation _runRightAnimation;
  late final SpriteAnimation _runDownRightAnimation;
  late final SpriteAnimation _standingAnimation;
  Direction direction = Direction.none;


  Player({super.position})
     : super(
         size: Vector2.all(50.0)
       ) {
        add(RectangleHitbox());
       }
 
  @override
  Future<void> onLoad() async {
    await _loadAnimations().then((_) => {animation = _standingAnimation});
  }

  Future<void> _loadAnimations() async {
    final spriteSheet = SpriteSheet(
      image: await game.images.load('player_spritesheet.png'),
      srcSize: Vector2(29.0, 32.0),
    );
 
    _runDownAnimation =
        spriteSheet.createAnimation(row: 0, stepTime: _animationSpeed, to: 4);

    _runDownLeftAnimation =
        spriteSheet.createAnimation(row: 0, stepTime: _animationSpeed, to: 4);
  
    _runLeftAnimation =
        spriteSheet.createAnimation(row: 1, stepTime: _animationSpeed, to: 4);
  
    _runUpLeftAnimation =
        spriteSheet.createAnimation(row: 2, stepTime: _animationSpeed, to: 4);
  
    _runUpAnimation =
        spriteSheet.createAnimation(row: 2, stepTime: _animationSpeed, to: 4);

    _runUpRightAnimation =
        spriteSheet.createAnimation(row: 2, stepTime: _animationSpeed, to: 4);
  
    _runRightAnimation =
        spriteSheet.createAnimation(row: 3, stepTime: _animationSpeed, to: 4);
    
    _runDownRightAnimation =
        spriteSheet.createAnimation(row: 3, stepTime: _animationSpeed, to: 4);
  
    _standingAnimation =
        spriteSheet.createAnimation(row: 0, stepTime: _animationSpeed, to: 1);
 }


  @override
  void update(double dt) {
    super.update(dt * max(input.length, 0.3));
    movePlayer(dt);
  }
  
  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);
    if (other is WorldCollidable) _pushOutOf(other);
  }

  void _pushOutOf(PositionComponent other) {
    final a = toAbsoluteRect();
    final b = other.toAbsoluteRect();
    final overlapX = min(a.right, b.right) - max(a.left, b.left);
    final overlapY = min(a.bottom, b.bottom) - max(a.top, b.top);

    if (overlapX < overlapY) {
      position.x += a.center.dx < b.center.dx ? -overlapX : overlapX;
    } else {
      position.y += a.center.dy < b.center.dy ? -overlapY : overlapY;
    }
  }
 
  void movePlayer(double dt) {
    if (direction == Direction.none) {
      animation = _standingAnimation;
      return;
    }
    animation = _animationFor(direction);
    position.add(input * (_playerSpeed * dt));
  }

  SpriteAnimation _animationFor(Direction d) => switch (d) {
    Direction.up => _runUpAnimation,
    Direction.down => _runDownAnimation,
    Direction.left => _runLeftAnimation,
    Direction.right => _runRightAnimation,
    Direction.upLeft => _runUpLeftAnimation,
    Direction.upRight => _runUpRightAnimation,
    Direction.downLeft => _runDownLeftAnimation,
    Direction.downRight => _runDownRightAnimation,
    Direction.none => _standingAnimation,
  };
}