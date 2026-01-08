import 'package:flutter/material.dart';

class FormLoginSection extends StatefulWidget {
  const FormLoginSection({super.key});

  static final emailController = TextEditingController();
  static final passwordController = TextEditingController();

  @override
  State<FormLoginSection> createState() => _FormLoginSectionState();
}

class _FormLoginSectionState extends State<FormLoginSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: FormLoginSection.emailController,
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.email),
          ),
          
        ),
        const SizedBox(height: 16),
        TextField(
          controller: FormLoginSection.passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.visibility),
          ),
        ),
      ],
    );
  }
}
