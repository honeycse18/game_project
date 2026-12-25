import 'package:flame/flame.dart';
import 'package:game_project/my_flame_game.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flame/game.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.fullScreen();
  await Flame.device.setLandscape();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  new({super.key});
  final game = MyFlameGame();
  @override
  Widget build(BuildContext context) {
    return GameWidget(game: game);
  }
}
