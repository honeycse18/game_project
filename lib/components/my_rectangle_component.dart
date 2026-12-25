import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:game_project/components/ball.dart';
import 'package:game_project/my_flame_game.dart';
import 'package:material_ui/material_ui.dart';

class MyRectangleComponent extends RectangleComponent
    with CollisionCallbacks, HasGameReference<MyFlameGame> {
  MyRectangleComponent({required super.position, required super.size})
    : super(anchor: Anchor.center);

  final Paint circlePaint = Paint()..color = Colors.white;
  Vector2 velocity = Vector2.zero();
  Vector2 target = Vector2.zero();
  final double speed = 50;

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
    paint = Paint()..color = Colors.deepOrange;
    return super.onLoad();
  }

  void update(double dt) {
    super.update(dt);
    // position.add(velocity * dt * speed);
    // if ((target - position).length < speed * dt) {
    //   position = target;
    //   velocity = Vector2.zero();
    // }
    // angle -= 0.025;
    // position.x += 40 * dt;
    // position.y += 40 * dt;
    // print('last update since: $dt');
  }

  moveToTarget(Vector2 target) {
    // angle += angleTo(target);
    this.target = target;
    // final direction = target - position;
    // velocity = direction.normalized();
    add(
      MoveEffect.by(
        target - position,
        EffectController(duration: 2, curve: Curves.easeInOut),
      ),
    );
  }

  rotateSmoothlyAndMoveToTarget(Vector2 target) {
    add(
      RotateEffect.by(
        angleTo(target),
        LinearEffectController(0.5),
        onComplete: () {
          moveToTarget(target);
        },
      ),
    );
  }

  void onCollisionStart(
    Set<Vector2> intersectionPoint,
    PositionComponent other,
  ) {
    if (other is Ball) {
      game.updateScore(other.number);
      other.removeFromParent();
    }
    super.onCollisionStart(intersectionPoint, other);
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
