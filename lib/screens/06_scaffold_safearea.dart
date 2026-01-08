// ============================================================================
// 📹 Video 2.6: Scaffold & SafeArea
// Durasi: ~8 menit
// ============================================================================
// 🎯 Tujuan: Memahami struktur halaman Flutter yang benar
// 💡 Penting: SafeArea mencegah UI ketutupan notch/navigation bar
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class ScaffoldSafeAreaDemo extends StatefulWidget {
  const ScaffoldSafeAreaDemo({super.key});

  @override
  State<ScaffoldSafeAreaDemo> createState() => _ScaffoldSafeAreaDemoState();
}

class _ScaffoldSafeAreaDemoState extends State<ScaffoldSafeAreaDemo> {
  bool useSafeArea = true;
  // int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scaffold & SafeArea'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        // actions: [
        //   IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        //   IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        // ],
      ),

      // drawer: Drawer(
      //   child: ListView(
      //     padding: EdgeInsets.zero,
      //     children: [
      //       const DrawerHeader(
      //         decoration: BoxDecoration(color: Colors.blue),
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           mainAxisAlignment: MainAxisAlignment.end,
      //           children: [
      //             CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
      //             SizedBox(height: 8),
      //             Text(
      //               'Nama User',
      //               style: TextStyle(color: Colors.white, fontSize: 18),
      //             ),
      //             Text(
      //               'user@email.com',
      //               style: TextStyle(color: Colors.white70),
      //             ),
      //           ],
      //         ),
      //       ),
      //       ListTile(
      //         leading: const Icon(Icons.home),
      //         title: const Text('Home'),
      //         onTap: () => Navigator.pop(context),
      //       ),
      //       ListTile(
      //         leading: const Icon(Icons.settings),
      //         title: const Text('Settings'),
      //         onTap: () => Navigator.pop(context),
      //       ),
      //     ],
      //   ),
      // ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle('📐 ANATOMI SCAFFOLD'),
            const SizedBox(height: 8),
            const InfoBox('''
Scaffold = "Kerangka" halaman Flutter

┌─────────────────────────────┐
│         AppBar              │ ← Header
├─────────────────────────────┤
│                             │
│          Body               │ ← Konten utama
│                             │
│                             │
├─────────────────────────────┤
│     BottomNavigationBar     │ ← Nav bawah
└─────────────────────────────┘
      FloatingActionButton    │ ← Tombol melayang

+ Drawer (menu samping)
            '''),

            const Divider(height: 32),

            const SectionTitle('🛡️ SAFEAREA'),
            const SizedBox(height: 8),
            const InfoBox('''
SafeArea = Hindari area "berbahaya"

Melindungi dari:
• Notch (poni HP)
• Status bar
• Navigation bar (gesture)
• Home indicator (iPhone)

TANPA SafeArea:
→ Konten bisa ketutupan notch!
            '''),

            const SizedBox(height: 16),

            SwitchListTile(
              title: const Text('Gunakan SafeArea'),
              subtitle: Text(
                useSafeArea ? 'UI aman dari notch' : 'UI bisa ketutupan',
              ),
              value: useSafeArea,
              onChanged: (v) => setState(() => useSafeArea = v),
            ),

            const SizedBox(height: 8),

            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Stack(
                  children: [
                    Container(
                      color: Colors.blue[50],
                      child: useSafeArea
                          ? const SafeArea(child: _SafeAreaContent())
                          : const _SafeAreaContent(),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 30,
                        color: Colors.black.withValues(alpha: 0.3),
                        child: const Center(
                          child: Text(
                            '📱 Area Notch',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 32),

            const SectionTitle('📏 MEDIAQUERY'),
            const SizedBox(height: 8),

            Builder(
              builder: (context) {
                final size = MediaQuery.of(context).size;
                final padding = MediaQuery.of(context).padding;

                return InfoBox('''
Dapatkan info layar dengan MediaQuery:

Ukuran layar:
• Width: ${size.width.toStringAsFixed(0)} px
• Height: ${size.height.toStringAsFixed(0)} px

Safe padding:
• Top: ${padding.top} (tinggi notch/status bar)
• Bottom: ${padding.bottom} (home indicator)

💡 Berguna untuk responsive design!
                ''');
              },
            ),

            const Divider(height: 32),

            const SectionTitle('📋 RANGKUMAN'),
            const SizedBox(height: 8),
            const InfoBox('''
┌─────────────┬─────────────────────────┐
│ Widget      │ Fungsi                  │
├─────────────┼─────────────────────────┤
│ Scaffold    │ Kerangka halaman        │
│ AppBar      │ Header + actions        │
│ Drawer      │ Menu samping            │
│ BottomNav   │ Navigasi bawah          │
│ FAB         │ Tombol aksi utama       │
│ SafeArea    │ Hindari notch           │
│ MediaQuery  │ Info ukuran layar       │
└─────────────┴─────────────────────────┘

🎯 TIPS:
• Selalu bungkus body dengan SafeArea
• Kecuali kalau mau gambar full screen
            '''),
          ],
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   child: const Icon(Icons.add),
      // ),

      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: _currentIndex,
      //   onTap: (i) => setState(() => _currentIndex = i),
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      //     BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
      //     BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      //   ],
      // ),
    );
  }
}

// Widget class untuk SafeArea content demo
class _SafeAreaContent extends StatelessWidget {
  const _SafeAreaContent();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        'Konten di sini. Perhatikan posisinya!',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
