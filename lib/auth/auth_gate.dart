import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../login/login_page.dart';// pastikan import home screen

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = snapshot.data?.session;

        // Jika user login → HomeScreen
        if (session != null) {
          return const HomeScreen();
        }

        // Jika tidak ada session → LoginPage
        return const LoginPage();
      },
    );
  }
}
