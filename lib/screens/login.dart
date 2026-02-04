import 'package:flutter/material.dart';
import '../utils/local_storage.dart';
import 'home.dart';
import 'signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  void _login() async {
    final success = await LocalStorage.login(
      emailCtrl.text.trim(),
      passCtrl.text.trim(),
    );

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Invalid credentials")),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _forgotPassword() {
    final emailCtrl2 = TextEditingController();
    final passCtrl2 = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Reset Password"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: emailCtrl2,
                decoration: const InputDecoration(
                    labelText: "Registered Email")),
            TextField(
                controller: passCtrl2,
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: "New Password")),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () =>
                  Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            child: const Text("Reset"),
            onPressed: () async {
              final email = emailCtrl2.text.trim();
              final newPass = passCtrl2.text.trim();

              final exists =
                  await LocalStorage.isEmailRegistered(
                      email);

              if (!exists) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(
                  content: Text("No account found"),
                ));
                return;
              }

              await LocalStorage.resetPassword(
                  email, newPass);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
                controller: emailCtrl,
                decoration:
                    const InputDecoration(labelText: "Email")),
            const SizedBox(height: 12),
            TextField(
                controller: passCtrl,
                obscureText: true,
                decoration:
                    const InputDecoration(labelText: "Password")),
            const SizedBox(height: 24),
            ElevatedButton(
                onPressed: _login,
                child: const Text("Login")),
            TextButton(
                onPressed: _forgotPassword,
                child: const Text("Forgot password?")),
            TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const SignupScreen()),
                  );
                },
                child: const Text("Create account")),
          ],
        ),
      ),
    );
  }
}