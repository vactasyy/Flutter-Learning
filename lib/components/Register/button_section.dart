import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/services/auth/auth_service.dart';

import 'form_section.dart';

class ButtonSection extends StatefulWidget {
  const ButtonSection({super.key});

  @override
  State<ButtonSection> createState() => _ButtonSectionState();
}

class _ButtonSectionState extends State<ButtonSection> {
  final AuthService _auth = AuthService();
  bool _loading = false;

  Future<void> _register() async {
    final email = FormSection.emailController.text.trim();
    final password = FormSection.passwordController.text.trim();
    final confirmPassword = FormSection.confirmPasswordController.text.trim();


    //bisa pake ini juga yang cepet
    // if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) { _showError('Semua field wajib diisi'); return; }

    if (email.isEmpty) {
    _showError('Email harus diisi');
    return;
  }

  if (password.isEmpty) {
    _showError('Password harus diisi');
    return;
  }

  if (confirmPassword.isEmpty) {
    _showError('Confirm password harus diisi');
    return;
  }


    if (password != confirmPassword) {
      _showError('Password dan Confirm Password tidak cocok');
      return;
    }

    setState(() => _loading = true);

    try {
      // Panggil Supabase
      await _auth.signUpWithEmailPassword(email, password);

      // Jika sukses, biasanya AuthGate otomatis redirect
      // Bisa juga tampilkan snack bar sukses sementara
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Register berhasil! Cek email untuk verifikasi.'),
          backgroundColor: Colors.green,
        ),
      );

      // Optional: Clear fields setelah submit
      FormSection.emailController.clear();
      FormSection.passwordController.clear();
      FormSection.confirmPasswordController.clear();
    } on Exception catch (e) {
      _showError(e.toString());
    } finally {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  void _showError(String msg) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _loading ? null : _register,
        style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        ),
        child: _loading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text('Create Account'),
      ),
    );
  }
}
