import 'dart:ui' show Offset;

import 'package:flame/components.dart';
import 'package:flame/experimental.dart';
import 'package:flame/game.dart';
import 'components/player.dart';
import 'components/world.dart';
import '../helpers/direction.dart' as helpers;
import 'components/world_collidable.dart';
import 'helpers/map_loader.dart';
 
class RayWorldGame extends FlameGame with HasCollisionDetection {
 final MapBackground _background = MapBackground();
 final Player _player = Player();

 @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Instancie _world e _player como já faz no seu projeto.

    _background
      ..anchor = Anchor.topLeft
      ..position = Vector2.zero()
      ..priority = -1;

    await world.add(_background);
    await _background.loaded;

    _player
      ..anchor = Anchor.center
      ..position = _background.size / 2
      ..priority = 0;

    await world.add(_player);
    await _player.loaded;

    camera.viewfinder.anchor = Anchor.center;

    camera.follow(
      _player,
      snap: true,
    );

    camera.setBounds(
      Rectangle.fromLTRB(
        0,
        0,
        _background.size.x,
        _background.size.y,
      ),
      considerViewport: true,
    );

    await addWorldCollision();
  }

  void onJoypadDirectionChanged(helpers.Direction direction) {
    _player.direction = direction;
  }

  Future<void> addWorldCollision() async {
    final collisionMap = await MapLoader.readRayWorldCollisionMap();
    for (final rect in collisionMap) {
      world.add(WorldCollidable()
        ..position = Vector2(rect.left, rect.top)
        ..width = rect.width
        ..height = rect.height);
    }
  }

  void onJoypadInputChanged(Offset input) {
    _player.input.setValues(input.dx, input.dy);
  }
}