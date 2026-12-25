import 'dart:ui';

import 'package:flame/components.dart';
import 'package:game_project/components/my_rectangle_component.dart';
import 'package:material_ui/material_ui.dart';

class MyPositionComponents extends PositionComponent {
  @override
  Future<void> onLoad() async {
    print('My Position Component loaded...');
    position = Vector2(200, 200);
    size = Vector2(100, 100);
    anchor = Anchor.center;
    scale = Vector2(1.5, 1.5);
    angle = 45 * 0.0174533;
    add(MyRectangleComponent(position: size / 2, size: Vector2.all(50)));
    return super.onLoad();
  }

  void update(double dt) {
    angle += 0.015;
    super.update(dt);
    // print('last update since: $dt');
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), Paint()..color = Colors.lightGreenAccent);
  }
}
