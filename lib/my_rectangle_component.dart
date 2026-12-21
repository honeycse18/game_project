import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';

class MyRectangleComponent extends RectangleComponent {
  MyRectangleComponent({required super.position, required super.size})
    : super(anchor: Anchor.center);

  final Paint circlePaint = Paint()..color = Colors.white;

  @override
  Future<void> onLoad() async {
    paint = Paint()..color = Colors.deepPurple;
    return super.onLoad();
  }

  void update(double dt) {
    super.update(dt);
    angle -= 0.025;
    position.x +=100*dt;
    print('last update since: $dt');
  }

  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawCircle(
      Offset(size.x / 2, size.x * 0.10),
      size.x * 0.10,
      circlePaint,
    );
  }
}
