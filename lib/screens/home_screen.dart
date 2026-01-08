import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/login/form_login.dart';
import 'package:flutter_basic_layout/services/auth/auth_service.dart';

class HomeScreen extends StatelessWidget {
    const HomeScreen({super.key});

@override
  Widget build(BuildContext context) {
    final auth = AuthService(); 
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modul 2: Flutter UI Thinking'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.signOut();

              FormLoginSection.emailController.clear();
              FormLoginSection.passwordController.clear();
              
              // AuthGate akan otomatis redirect karena session null
            },
          ),
        ],
      ),
    );
  }
}