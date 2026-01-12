import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/screens/register/register_screen.dart';

class FooterLogin extends StatelessWidget {
  const FooterLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Don\'t have an account? ',
            style: TextStyle(
              color: Color(0xFFB0B0B0),
            ),
          ),
          GestureDetector(
            onTap: () {
              // TODO: navigate to login page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterPage()),
              );
            },
            child: const Text(
              'Sign Up',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.normal,

              ),
            ),
          ),
        ],
      ),
    );
  }
}
