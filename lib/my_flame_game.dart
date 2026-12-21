import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:game_project/my_position_components.dart';
import 'package:game_project/my_rectangle_component.dart';
import 'package:material_ui/material_ui.dart';

class MyFlameGame extends FlameGame {
  @override
  Color backgroundColor() => Colors.green;
  bool get debugMode => false;
  @override
  Future<void> onLoad() async {
    print(size);
    add(MyPositionComponents());
    add(MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    return super.onLoad();
  }

  void update(double dt) {
    super.update(dt);
    print('last update since: $dt');
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    print('rendering.....');
  }
}
