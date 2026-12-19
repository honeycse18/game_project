import 'package:game_project/my_flame_game.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flame/game.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final game = MyFlameGame();
    return MaterialApp(
      title: 'Game',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: GameWidget(game: game),
    );
  }
}
