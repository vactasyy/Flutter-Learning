import 'package:flutter/material.dart';

class HeaderLogin extends StatelessWidget {
  const HeaderLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Icon(Icons.image,
          size: 80,),
        ),
        SizedBox(height: 16,),
        Center(
          child: Text('Welcome Back',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
        ),

        Center(
          child: Text('Enter your details to continue your\nlearning journey',
          textAlign: TextAlign.center,  
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.normal,
            color: Colors.grey,
          ),
          ),
        ),
      ],

    );
  }
}