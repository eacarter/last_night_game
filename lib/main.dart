import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/title_screen.dart';
import 'screens/epilogue_screen.dart';
import 'engine/game_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  // Uncomment for AdMob: await MobileAds.instance.initialize();
  runApp(const LastNightApp());
}

class LastNightApp extends StatelessWidget {
  const LastNightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Last Night',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF4A9EFF),
          secondary: Color(0xFFFFD700),
          surface: Color(0xFF0D0D1A),
        ),
      ),
      home: const GameRoot(),
      routes: {
        '/epilogue': (context) => const EpilogueScreen(),
      },
    );
  }
}

class GameRoot extends StatefulWidget {
  const GameRoot({super.key});

  @override
  State<GameRoot> createState() => _GameRootState();
}

class _GameRootState extends State<GameRoot> {
  final GameState _gameState = GameState();

  @override
  Widget build(BuildContext context) {
    return GameStateProvider(
      gameState: _gameState,
      child: const TitleScreen(),
    );
  }
}
