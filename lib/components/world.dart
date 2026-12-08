import 'package:flame/components.dart';
 
class MapBackground extends SpriteComponent with HasGameReference {
 @override
 Future<void>? onLoad() async {
   sprite = await game.loadSprite('rayworld_background.png');
   size = sprite!.originalSize;
   return super.onLoad();
 }
}
