import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'lib/assets/images/login_header.png',
          height: 80,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 15),
        Text(
          "Welcome To Masoem Legends",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade800,
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
