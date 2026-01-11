import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/components/Theme/theme_background.dart';
import 'package:flutter_basic_layout/services/auth/auth_gate.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter UI Thinking',

      /// 🔥 GUNAKAN THEME DARI theme_background.dart
      theme: AppTheme.darkTheme,

      /// 🔐 AUTH STATE
      home: const AuthGate(),
    );
  }
}
