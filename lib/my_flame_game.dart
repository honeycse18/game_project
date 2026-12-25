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
  Color backgroundColor() => Colors.black;
  bool get debugMode => false;
  late SpawnComponent ballSpawner;
  late MyRectangleComponent mrc;
  final random = Random();
  int score = 0;
  late TextComponent scoreTextComponent;
  late TextComponent remainingTimeTextComponent;
  late TextComponent screenMsgTextComponent;
  late TextComponent highScoreTextComponent;
  String screenMsg = 'Tap anywhere to start';
  final maxTime = 30;
  int highScore = 0;
  late Timer timer;
  int remainingTime = 0;
  bool isGameRunning = false;

  @override
  Future<void> onLoad() async {
    print(size);
    remainingTime = maxTime;
    // add(MyPositionComponents());
    // add(MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    // add(MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    //add(mrc = MyRectangleComponent(position: size / 2, size: Vector2(50, 150)));
    add(
      ballSpawner = SpawnComponent(
        period: 1,
        autoStart: false,
        factory: (_) {
          return Ball(radius: 20, number: random.nextInt(10) + 1);
        },
        area: Rectangle.fromLTRB(20, 20, size.x - 20, size.y - 20),
      ),
    );
    add(
      scoreTextComponent = TextComponent(
        text: 'Score:$score',
        anchor: Anchor.topRight,
        position: Vector2(size.x / 2.25, 10),
      ),
    );
    add(
      highScoreTextComponent = TextComponent(
        text: 'H/S:$highScore',
        anchor: Anchor.topRight,
        position: Vector2(size.x, 40),
      ),
    );

    add(
      remainingTimeTextComponent = TextComponent(
        text: 'Time:${remainingTime}s',
        anchor: Anchor.center,
        position: Vector2(size.x / 2, 40),
        textRenderer: TextPaint(style: TextStyle(fontSize: 30)),
      ),
    );
    add(
      screenMsgTextComponent = TextComponent(
        text: 'ScreenMsg',
        anchor: Anchor.center,
        position: size / 2,
        textRenderer: TextPaint(
          style: TextStyle(fontSize: size.x * 0.07, color: Colors.white),
        ),
      ),
    );
    timer = Timer(
      1,
      autoStart: false,
      repeat: true,
      onTick: () {
        remainingTime--;
        if (remainingTime == 0) {
          finishGame();
        }
      },
    );
    // add(Ball(radius: 20, number: 10));
    return super.onLoad();
  }

  void update(double dt) {
    timer.update(dt);
    screenMsgTextComponent.text = screenMsg;
    scoreTextComponent.text = 'Score: $score';
    remainingTimeTextComponent.text = 'Time:${remainingTime}s';
    highScoreTextComponent.text = 'H/S: $highScore';
    super.update(dt);
    //  print('last update since: $dt');
  }

  updateScore(int value) {
    score += value;
  }

  void onTapDown(TapDownEvent event) {
    // mrc.lookAt(event.localPosition);
    // mrc.moveToTarget(event.localPosition);
    if (!isGameRunning) {
      startGame();
    } else {
      mrc.rotateSmoothlyAndMoveToTarget(event.localPosition);
      super.onTapDown(event);
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    // print('rendering.....');
  }

  void finishGame() {
    timer.stop();
    ballSpawner.timer.stop();
    screenMsg = 'Tap anywhere to play again';
    isGameRunning = false;
    if (score > highScore) {
      highScore = score;
      screenMsg = 'New High Score!!!\nTap anywhere to play again';
    }
    remove(mrc);
  }

  void startGame() {
    remainingTime = maxTime;
    score = 0;
    screenMsg = '';
    add(mrc = MyRectangleComponent(position: size / 2, size: Vector2(30, 120)));
    isGameRunning = true;
    timer.start();
    ballSpawner.timer.start();
  }
}
