import 'package:flutter/material.dart';
import '../utils/local_storage.dart';
import 'onboarding.dart';
import 'login.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkFlow();
  }

  void _checkFlow() async {
    await Future.delayed(const Duration(seconds: 2));

    final onboardingDone =
        await LocalStorage.isOnboardingDone();
    final loggedIn = await LocalStorage.isLoggedIn();

    if (!onboardingDone) {
      _go(const OnboardingScreen());
    } else if (loggedIn) {
      _go(const HomeScreen());
    } else {
      _go(const LoginScreen());
    }
  }

  void _go(Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}