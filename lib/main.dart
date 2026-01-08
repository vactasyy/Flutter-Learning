// ============================================================================
// 🎬 Modul 2: Flutter UI Thinking
// Nafanesia Academy - Pre-class (Matrikulasi)
// ============================================================================
// Target: Mengubah mindset dari "Hafal Widget" jadi "Paham Struktur Layout"
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_basic_layout/auth/auth_gate.dart';
import 'package:flutter_basic_layout/auth/auth_service.dart';
import 'package:flutter_basic_layout/components/Login/form_login.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:flutter_basic_layout/register/register_screen.dart';
import 'components/components.dart';
import 'screens/01_widget_tree.dart';
import 'screens/02_row_column_stack.dart';
import 'screens/03_container_sizedbox.dart';
import 'screens/04_scrollable_widgets.dart';
import 'screens/05_stateless_stateful.dart';
import 'screens/06_scaffold_safearea.dart';
import 'screens/07_input_widgets.dart';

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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.blueAccent],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🎓 Nafanesia Academy',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                SizedBox(height: 4),
                Text(
                  'Pre-class (Matrikulasi)',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Target: Paham struktur layout, bukan sekadar hafal widget',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '📚 Daftar Materi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          // Menggunakan MenuCard component
          const MenuCard(
            icon: '🌳',
            title: 'Video 2.1: Widget Tree & Element Tree',
            duration: '~8 menit',
            description: 'Teori Three Trees, kenapa const penting',
            screen: WidgetTreeDemo(),
          ),

          const MenuCard(
            icon: '📐',
            title: 'Video 2.2: Row, Column, & Stack',
            duration: '~12 menit',
            description: 'Layout dasar, Expanded vs Flexible, Overflow',
            screen: RowColumnStackDemo(),
          ),

          const MenuCard(
            icon: '📦',
            title: 'Video 2.3: Container vs SizedBox',
            duration: '~10 menit',
            description: 'Kapan pakai apa? BoxDecoration, padding',
            screen: ContainerSizedBoxDemo(),
          ),

          const MenuCard(
            icon: '📜',
            title: 'Video 2.4: Scrollable Widgets',
            duration: '~12 menit',
            description: 'ListView, GridView, common errors',
            screen: ScrollableWidgetsDemo(),
          ),

          const MenuCard(
            icon: '🔄',
            title: 'Video 2.5: Stateless vs Stateful',
            duration: '~15 menit',
            description: 'setState, Lifecycle, dispose warning',
            screen: StatelessStatefulDemo(),
          ),

          const MenuCard(
            icon: '🏗️',
            title: 'Video 2.6: Scaffold & SafeArea',
            duration: '~8 menit',
            description: 'Struktur halaman, drawer, bottom nav',
            screen: ScaffoldSafeAreaDemo(),
          ),

          const MenuCard(
            icon: '✏️',
            title: 'Video 2.7: Input Widgets',
            duration: '~12 menit',
            description: 'TextField, Form, Validation',
            screen: InputWidgetsDemo(),
          ),

          const SizedBox(height: 24),

          // Tips menggunakan WarningBox component
          const WarningBox(
            '''
💡 Tips Rekaman:
• Zoom in kode biar enak dilihat di HP
• Pakai hot reload untuk demo real-time
• Jelaskan sambil coding
            ''',
            borderColor: Colors.amber,
            backgroundColor: Color(0xFFFFF8E1),
          ),
        ],
      ),
    );
  }
}
