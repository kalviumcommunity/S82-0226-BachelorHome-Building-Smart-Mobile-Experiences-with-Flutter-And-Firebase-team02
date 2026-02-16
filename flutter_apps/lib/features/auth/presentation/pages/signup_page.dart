import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Signup Screen Placeholder"),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text("Back to Login"),
            ),
          ],
        ),
      ),
    );
  }
}
