import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:game_project/my_position_components.dart';
import 'package:material_ui/material_ui.dart';

class MyFlameGame extends FlameGame {
  @override
  Color backgroundColor() => Colors.green;
  bool get debugMode => true;
  @override
  Future<void> onLoad() async {
    print(size);
    add(MyPositionComponents());
    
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
