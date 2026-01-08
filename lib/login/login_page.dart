import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/Login/button_login.dart';
import 'package:flutter_basic_layout/components/Login/footer_login.dart';
import 'package:flutter_basic_layout/components/Login/form_login.dart';
import 'package:flutter_basic_layout/components/Login/header_login.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderLogin(),
                const SizedBox(height: 24),

                const FormLoginSection(),
                const SizedBox(height: 24),

                // const ForgotPasswordPage(),
                // const SizedBox(height: 8,),

                const Center(child: ButtonLogin()),
                const SizedBox(height: 24),

                // Divider
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('Or sign in with'),
                    ),
                    Expanded(child: Divider()),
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

