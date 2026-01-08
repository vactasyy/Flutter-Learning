import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/Register/button_section.dart';
import 'package:flutter_basic_layout/components/Register/footer_section.dart';
import 'package:flutter_basic_layout/components/Register/form_section.dart';
import 'package:flutter_basic_layout/components/Register/header_section.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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
                // 🔙 Custom Back (tanpa AppBar)
                IconButton(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),

                const SizedBox(height: 8),
                const HeaderSection(),
                const SizedBox(height: 24),

                const FormSection(),
                const SizedBox(height: 24),

                const Center(child: ButtonSection()),
                const SizedBox(height: 24),

                const FooterSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
