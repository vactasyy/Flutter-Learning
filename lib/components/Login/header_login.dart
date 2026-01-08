import 'package:flutter/material.dart';

class HeaderLogin extends StatelessWidget {
  const HeaderLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome Back!',
        style: TextStyle(
          fontSize: 24,
        ),
        ),

        Text('Start your Flutter jorney today',
        style: TextStyle(
          fontSize: 14,
          fontStyle: FontStyle.italic,
        ),
        ),
      ],

    );
  }
}