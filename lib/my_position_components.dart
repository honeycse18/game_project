import 'dart:ui';

import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';

class MyPositionComponents extends PositionComponent {
  @override
  Future<void> onLoad() async {
    print('My Position Component loaded...');
    position = Vector2(200, 200);
    size = Vector2(100, 100);
    anchor = Anchor.center;
    scale = Vector2(1.5, 1.5);
    return super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), Paint()..color = Colors.pink);
  }
}
