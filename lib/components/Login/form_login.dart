import 'package:flutter/material.dart';

class FormLoginSection extends StatefulWidget {
  const FormLoginSection({super.key});

  // Static controllers, bisa dipakai langsung
  static final emailController = TextEditingController();
  static final passwordController = TextEditingController();

  @override
  State<FormLoginSection> createState() => _FormLoginSectionState();
}

class _FormLoginSectionState extends State<FormLoginSection> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 EMAIL
        const Text(
          'Email Address',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.white
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: FormLoginSection.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: 'name@example.com',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 18),

        // 🔹 PASSWORD
        const Text(
          'Password',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.white
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: FormLoginSection.passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: 'Enter your password',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // ❌ Jangan dispose static controller
  @override
  void dispose() {
    super.dispose();
  }
}
