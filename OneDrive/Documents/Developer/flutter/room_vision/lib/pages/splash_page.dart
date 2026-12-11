import 'dart:async';

import 'package:flutter/material.dart';

import 'onboarding1_page.dart';

// Splash Screen
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _navigationTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding1Page()),
      );
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/decorai_house_logo.png',
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 15),

            const Text(
              'DecorAI',
              style: TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.bold,
                color: Color(0xFF593B25),
              ),
            ),

            const SizedBox(height: 28),
            const Text(
              'Home Decor Shopping\nwith AI',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                color: Color(0xFF666666),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
