import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:game_project/components/ball.dart';
import 'package:game_project/components/my_position_components.dart';
import 'package:game_project/components/my_rectangle_component.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flame/experimental.dart';

class MyFlameGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  @override
  Color backgroundColor() => Colors.green;
  bool get debugMode => false;
  late SpawnComponent ballSpawner;
  late MyRectangleComponent mrc;
  final random = Random();
  int score = 0;
  late TextComponent scoreTextComponent;
  @override
  Future<void> onLoad() async {
    print(size);
    // add(MyPositionComponents());
    // add(MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    // add(MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    add(mrc = MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    add(
      ballSpawner = SpawnComponent(
        period: 1,
        factory: (amount) {
          return Ball(radius: 20, number: random.nextInt(10) + 1);
        },
        area: Rectangle.fromLTRB(20, 20, size.x - 20, size.y - 20),
      ),
    );
    add(
      scoreTextComponent = TextComponent(
        text: 'Score:$score',
        anchor: Anchor.topRight,
        position: Vector2(size.x / 2, 10),
      ),
    );
    // add(Ball(radius: 20, number: 10));
    return super.onLoad();
  }

  void update(double dt) {
    scoreTextComponent.text = 'Score: $score';
    super.update(dt);
    //  print('last update since: $dt');
  }

  updateScore(int value) {
    score += value;
  }

  void onTapDown(TapDownEvent event) {
    // mrc.lookAt(event.localPosition);
    // mrc.moveToTarget(event.localPosition);
    mrc.rotateSmoothlyAndMoveToTarget(event.localPosition);
    super.onTapDown(event);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    // print('rendering.....');
  }
}
