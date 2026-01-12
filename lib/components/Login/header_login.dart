import 'package:flutter/material.dart';

class HeaderLogin extends StatelessWidget {
  const HeaderLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Image.asset(
            'images/logo.png',
            width: 80,
            height: 80,
            fit: BoxFit.contain,
          ),
        ),
        Center(
          child: Text('Welcome Back',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
        ),

        const Center(
          child: Text('Enter your details below to continue your\nlearning journey',
          textAlign: TextAlign.center,  
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.normal,
            color: Color(0xFFB0B0B0),
          ),
          ),
        ),
      ],

    );
  }
}