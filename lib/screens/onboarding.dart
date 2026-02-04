import 'package:flutter/material.dart';
import '../utils/local_storage.dart';
import 'login.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F9),
      body: Center( // ⭐ centers everything on screen
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // vertical center
            crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
            children: [
              // 🔹 Company Logo
              Image.asset(
                'assets/company_logo.png',
                height: 140,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 40),

              // 🔹 Title
              const Text(
                "Welcome to eMilo",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // 🔹 Dive Deep Button
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text("Dive Deep"),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () async {
                  await LocalStorage.setOnboardingDone();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}