import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'auth_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.read<AuthModel>().login('user@example.com'),
          child: const Text('Continue'),
        ),
      ),
    );
  }
}
