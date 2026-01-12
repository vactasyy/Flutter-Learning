import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/register/button_section.dart';
import 'package:flutter_basic_layout/components/register/footer_section.dart';
import 'package:flutter_basic_layout/components/register/form_section.dart';
import 'package:flutter_basic_layout/components/register/header_section.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161C2A),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderSection(),
              const SizedBox(height: 16),

              // 🔹 FORM CARD
              Padding(
                padding: const EdgeInsets.all(16),
                child: const FormSection(),
              ),

              const SizedBox(height: 24),
              const ButtonSection(),
              const SizedBox(height: 32),
              const FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}
