import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/login/button_login.dart';
import 'package:flutter_basic_layout/components/login/footer_login.dart';
import 'package:flutter_basic_layout/components/login/form_login.dart';
import 'package:flutter_basic_layout/components/login/header_login.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161C2A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderLogin(),
                const SizedBox(height: 42),

                // Form login tanpa parameter
                const FormLoginSection(),
                const SizedBox(height: 12),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: tambahkan navigasi ke halaman forgot password
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => ForgotPasswordPage()));
                      print("Forgot Password clicked");
                    },
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                const Center(child: ButtonLogin()),
                const SizedBox(height: 24),

                // Divider
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: const Color(0xFFB0B0B0),
                        thickness: 0.4,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'OR CONTINUE WITH',
                        style: TextStyle(
                          color: Color(0xFFB0B0B0),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: const Color(0xFFB0B0B0),
                        thickness: 0.4,
                      ),
                    ),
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
