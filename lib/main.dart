import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/services/auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
      url: 'https://imdltobokjkxrbjoyyup.supabase.co',
      anonKey: 'sb_publishable_naD91D6RYtfeK-CzCQOz9w_YGh7d7AL',
    );
    runApp(MyApp());
  }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter UI Thinking',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const AuthGate(), // ✅ AUTH STATE ENTRY POINT
    );
  }
}
