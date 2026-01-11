import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/login/button_login.dart';
import 'package:flutter_basic_layout/components/login/footer_login.dart';
import 'package:flutter_basic_layout/components/login/form_login.dart';
import 'package:flutter_basic_layout/components/login/header_login.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        color: const Color(0xFF161C2A),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderLogin(),
                const SizedBox(height: 32),

                // 🔹 FORM CARD
                Container(
                  child: const FormLoginSection(),
                ),

                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot Password?',
                    style: TextStyle(
                      color: Colors.blue
                    ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                const ButtonLogin(),
                const SizedBox(height: 32),

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'OR CONTINUE WITH',
                        style: theme.textTheme.labelSmall,
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 24),
                const FooterLogin(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
