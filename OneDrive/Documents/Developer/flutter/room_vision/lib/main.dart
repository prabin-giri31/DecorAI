import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:room_vision/pages/splash_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const DecorAI());

  // Hide system navigation and status bars
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
}

class DecorAI extends StatelessWidget {
  const DecorAI({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
