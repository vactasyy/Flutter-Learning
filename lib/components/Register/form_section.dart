import 'package:flutter/material.dart';

class FormSection extends StatefulWidget {
  const FormSection({super.key});

  // 🔹 Static controllers supaya ButtonSection bisa akses
  static final emailController = TextEditingController();
  static final passwordController = TextEditingController();
  static final confirmPasswordController = TextEditingController();

  @override
  State<FormSection> createState() => _FormSectionState();
}

class _FormSectionState extends State<FormSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email Address',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: FormSection.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: 'hello@example.com',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.email),
          ),
        ),
        const SizedBox(height: 18),

        const Text(
          'Password',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: FormSection.passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: 'Enter your password',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.visibility_off),
          ),
        ),
        const SizedBox(height: 18),

        const Text(
          'Confirm Password',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: FormSection.confirmPasswordController,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: 'Confirm your password',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.visibility_off),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    FormSection.emailController.dispose();
    FormSection.passwordController.dispose();
    FormSection.confirmPasswordController.dispose();
    super.dispose();
  }
}
