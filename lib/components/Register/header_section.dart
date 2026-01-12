import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // 👈 ini kuncinya
      children: const [
        Text(
          'Create Account',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        SizedBox(height: 4),
        Text('Start your Flutter journey today.',
        style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.normal,
            color: Color(0xFFB0B0B0),
          ),
        ),
      ],
    );
  }
}
