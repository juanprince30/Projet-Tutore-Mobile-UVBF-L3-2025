import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/pages/homepages/Homepage.dart';
import 'package:mapharma/pages/onboardingpages/onboarding.dart';
import 'package:mapharma/tools/color.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0.0, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();

    // Redirige vers la page d’accueil après 3 secondes
    Timer(const Duration(seconds: 3), () async{
      String? accessToken = await storage.read(key: 'access_token');
      String? tokenSavedAt = await storage.read(key: 'token_saved_at');
      if (!mounted) return;

      bool shouldRedirectToOnboarding = false;

      if (accessToken == null || accessToken.isEmpty) {
        shouldRedirectToOnboarding = true;
      } else if (tokenSavedAt != null) {
        DateTime savedDate = DateTime.parse(tokenSavedAt);
        Duration difference = DateTime.now().difference(savedDate);

        if (difference.inDays >= 14) {
          shouldRedirectToOnboarding = true;
        }
      } else {
        shouldRedirectToOnboarding = true;
      }

      if (shouldRedirectToOnboarding) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Onboarding(),
          ),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Homepage(),
          ),
        );
      }


      print("token=$accessToken");
      print("date=$tokenSavedAt");

       
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: thirdColor,
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Image.asset('assets/images/logo_pur.png', width: 150, height: 150),
        ),
      ),
    );
  }
}
