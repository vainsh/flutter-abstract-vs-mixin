// Real Flutter Example (copy into any Flutter app with material.dart)
// Shows how Flutter developers actually use a Mixin on a screen's State.

import 'package:flutter/material.dart';

// 1. Mixin: Reuse loading state + snackbar helper on ANY StatefulWidget screen
mixin ScreenHelperMixin<T extends StatefulWidget> on State<T> {
  bool isLoading = false;

  void setLoading(bool value) {
    if (!mounted) return;
    setState(() => isLoading = value);
  }

  void showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

// 2. Screen using the mixin with `with ScreenHelperMixin`
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with ScreenHelperMixin {
  Future<void> _onLoginTap() async {
    setLoading(true);
    await Future<void>.delayed(const Duration(seconds: 1));
    setLoading(false);
    showMessage('Welcome back!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mixin in Flutter')),
      body: Center(
        child: ElevatedButton(
          onPressed: isLoading ? null : _onLoginTap,
          child: Text(isLoading ? 'Loading...' : 'Login'),
        ),
      ),
    );
  }
}
