// ============================================================================
// 📹 Video 2.5: Stateless vs Stateful & Lifecycle
// Durasi: ~15 menit
// ============================================================================
// 🎯 Tujuan: Memahami kapan pakai Stateless/Stateful & Lifecycle widget
// 💡 Penting: initState untuk init, dispose untuk cleanup!
// ============================================================================

import 'dart:async';
import 'package:flutter/material.dart';
import '../components/components.dart';

class StatelessStatefulDemo extends StatelessWidget {
  const StatelessStatefulDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Stateless vs Stateful'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'Konsep'),
              Tab(text: 'setState'),
              Tab(text: 'Lifecycle'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_KonsepTab(), _SetStateTab(), _LifecycleTab()],
        ),
      ),
    );
  }
}

// =============================================================================
// TAB 1: KONSEP STATELESS vs STATEFUL
// =============================================================================
class _KonsepTab extends StatelessWidget {
  const _KonsepTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConceptCard(
            title: '📦 STATELESS Widget',
            color: Colors.blue,
            content: '''
"Benda Mati" - Tidak berubah setelah dibuat

Contoh:
• Text, Icon, Image
• Widget yang isinya statis

Karakteristik:
• Tidak punya State
• build() cuma dipanggil sekali
• Ringan & efisien
            ''',
            example: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.star, size: 40, color: Colors.amber),
                Text('Static Text', style: TextStyle(fontSize: 18)),
                Icon(Icons.favorite, size: 40, color: Colors.red),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const ConceptCard(
            title: '🔄 STATEFUL Widget',
            color: Colors.green,
            content: '''
"Benda Hidup" - Bisa berubah saat runtime

Contoh:
• Tombol like (aktif/tidak)
• Counter (angka naik)
• Form (input berubah)

Karakteristik:
• Punya State (data yang bisa berubah)
• build() dipanggil setiap setState()
• Sedikit lebih berat
            ''',
            example: _SimpleCounter(),
          ),

          const SizedBox(height: 16),

          const InfoBox('''
🎯 KAPAN PAKAI APA?

┌─────────────┬─────────────────────────┐
│ Stateless   │ UI statis, tidak       │
│             │ berubah setelah dibuat │
├─────────────┼─────────────────────────┤
│ Stateful    │ UI dinamis, ada        │
│             │ interaksi user         │
└─────────────┴─────────────────────────┘
          '''),
        ],
      ),
    );
  }
}

class _SimpleCounter extends StatefulWidget {
  const _SimpleCounter();

  @override
  State<_SimpleCounter> createState() => _SimpleCounterState();
}

class _SimpleCounterState extends State<_SimpleCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () => setState(() => count--),
          icon: const Icon(Icons.remove_circle),
        ),
        Text(
          '$count',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: () => setState(() => count++),
          icon: const Icon(Icons.add_circle),
        ),
      ],
    );
  }
}

// =============================================================================
// TAB 2: SETSTATE DEMO
// =============================================================================
class _SetStateTab extends StatefulWidget {
  const _SetStateTab();

  @override
  State<_SetStateTab> createState() => _SetStateTabState();
}

class _SetStateTabState extends State<_SetStateTab> {
  int counter = 0;
  bool isLiked = false;
  Color boxColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('🔄 setState() Explained'),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'setState() = "Hoi Flutter, data gw berubah!\nTolong gambar ulang layarnya!"',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 24),

          DemoCard(
            title: 'Demo 1: Counter',
            child: Column(
              children: [
                Text(
                  '$counter',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => setState(() => counter--),
                      child: const Text('-'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () => setState(() => counter++),
                      child: const Text('+'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          DemoCard(
            title: 'Demo 2: Like Button',
            child: IconButton(
              iconSize: 48,
              onPressed: () => setState(() => isLiked = !isLiked),
              icon: Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                color: isLiked ? Colors.red : Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 16),

          DemoCard(
            title: 'Demo 3: Change Color',
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: boxColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children:
                      [Colors.blue, Colors.red, Colors.green, Colors.purple]
                          .map(
                            (c) => GestureDetector(
                              onTap: () => setState(() => boxColor = c),
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: c,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: boxColor == c
                                        ? Colors.black
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const InfoBox('''
📝 SINTAKS setState:

setState(() {
  counter = counter + 1;
  // atau
  counter++;
});

⚠️ PENTING:
• setState() trigger build() ulang
• Hanya update yang perlu saja
• Jangan panggil di initState()
          '''),
        ],
      ),
    );
  }
}

// =============================================================================
// TAB 3: LIFECYCLE DEMO
// =============================================================================
class _LifecycleTab extends StatefulWidget {
  const _LifecycleTab();

  @override
  State<_LifecycleTab> createState() => _LifecycleTabState();
}

class _LifecycleTabState extends State<_LifecycleTab> {
  Timer? _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                const Text('⏱️ Timer (started in initState)'),
                Text(
                  '$_seconds detik',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const SectionTitle('📊 LIFECYCLE STATEFUL WIDGET'),
          const SizedBox(height: 8),

          const LifecycleStepCard(
            title: '1. initState()',
            subtitle: 'Jalan SEKALI saat widget dibuat',
            content:
                '• Request API pertama kali\n• Initialize controller\n• Start timer/listener',
            color: Colors.green,
          ),

          const LifecycleStepCard(
            title: '2. build()',
            subtitle: 'Jalan setiap setState() dipanggil',
            content: '• Render UI\n• Bisa jalan berkali-kali',
            color: Colors.blue,
          ),

          const LifecycleStepCard(
            title: '3. dispose()',
            subtitle: 'Jalan SEKALI saat widget dihapus',
            content:
                '• Cancel timer\n• Close controller\n• Unsubscribe listener',
            color: Colors.red,
          ),

          const SizedBox(height: 16),

          const WarningBox(
            '''
🚨 JANGAN LUPA DISPOSE!

Kalau lupa dispose:
• Timer terus jalan → HP panas
• Listener masih aktif → Memory leak
• Controller tidak ditutup → Bug aneh

📱 Hasilnya: HP PANAS, BOROS BATERAI!
            ''',
            borderColor: Colors.red,
            backgroundColor: Color(0xFFFDE8E8),
          ),

          const SizedBox(height: 16),

          const InfoBox('''
📋 RANGKUMAN LIFECYCLE:

┌─────────────────┬─────────────────────┐
│ Method          │ Kapan Jalan         │
├─────────────────┼─────────────────────┤
│ initState()     │ Widget lahir (1x)   │
│ build()         │ Setiap setState()   │
│ dispose()       │ Widget mati (1x)    │
└─────────────────┴─────────────────────┘

🎯 TIPS SENIOR:
• initState → Init data, start timer
• dispose → Cleanup WAJIB!
          '''),
        ],
      ),
    );
  }
}
