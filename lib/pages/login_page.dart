import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Center(
        child: Text(
          'Login Page',
          style: TextStyle(
            fontSize: 25,
            color: const Color.fromARGB(255, 62, 153, 228),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
