import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/login/form_login.dart';
import 'package:flutter_basic_layout/services/auth/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF161C2A),

      appBar: AppBar(
        title: const Text(
          'Studi Kasus',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.signOut();
              FormLoginSection.emailController.clear();
              FormLoginSection.passwordController.clear();
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              Text(
                'Welcome 👋',
                style: theme.textTheme.headlineLarge,
              ),

              const SizedBox(height: 8),

              Text(
                'You are successfully logged in.',
                style: theme.textTheme.bodyMedium,
              ),

              const SizedBox(height: 32),

              // 🔹 Surface Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: theme.colorScheme.surface,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.dashboard,
                      color: theme.colorScheme.secondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'This is your home dashboard area',
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
