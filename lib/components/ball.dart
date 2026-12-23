import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/geometry.dart';
import 'package:game_project/my_flame_game.dart';
import 'package:material_ui/material_ui.dart';

class Ball extends CircleComponent {
  Ball({required super.radius, required this.number})
    : super(
        anchor: Anchor.center,
        children: [CircleHitbox(collisionType: CollisionType.passive)],
      );
  final int number;
  late TextComponent numberTxtComponent;

  @override
  Future<void> onLoad() async {
    // position = Vector2(game.size.x * 0.10, game.size.y * 0.10);
    numberTxtComponent = TextComponent(
      text: '$number',
      anchor: Anchor.center,
      position: size / 2,
      textRenderer: TextPaint(
        style: TextStyle(color: Colors.black, fontSize: 25),
      ),
    );
    add(numberTxtComponent);
    // Future.delayed(Duration(seconds: 2), () {
    //   removeFromParent();
    // });
    add(
      SequenceEffect([
        ScaleEffect.to(Vector2.all(0.0), EffectController(duration: 5)),
        RemoveEffect(),
      ]),
    );
    return super.onLoad();
  }
}
