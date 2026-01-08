// ============================================================================
// 📹 Video 2.3: Container, SizedBox, & Padding
// Durasi: ~10 menit
// ============================================================================
// 🎯 Tujuan: Memilih widget yang tepat untuk styling
// 💡 Senior Tips: SizedBox lebih ringan dari Container!
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class ContainerSizedBoxDemo extends StatelessWidget {
  const ContainerSizedBoxDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Container vs SizedBox'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================================================================
            // BAGIAN 1: SIZEDBOX vs CONTAINER
            // ================================================================
            const SectionTitle('1️⃣ SIZEDBOX vs CONTAINER'),
            const SizedBox(height: 8),
            const InfoBox('''
🤔 Kapan pakai apa?

✅ SIZEDBOX - Untuk:
   • Spasi kosong antar widget
   • Set ukuran fixed (width/height)
   • Lebih RINGAN! (const)

✅ CONTAINER - Untuk:
   • Background color
   • Border & shadow
   • Margin & padding bersamaan
            '''),

            const SizedBox(height: 16),
            const Text('Contoh: Spasi dengan SizedBox'),
            Row(
              children: [
                Container(width: 50, height: 50, color: Colors.blue),
                const SizedBox(width: 16),
                Container(width: 50, height: 50, color: Colors.green),
                const SizedBox(width: 16),
                Container(width: 50, height: 50, color: Colors.red),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 2: PADDING WIDGET
            // ================================================================
            const SectionTitle('2️⃣ PADDING WIDGET'),
            const SizedBox(height: 8),
            const InfoBox('''
💡 Butuh padding saja? Pakai Padding widget!
   Lebih readable daripada Container

Container(padding: ...) vs Padding(padding: ...)
            '''),

            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text('✅ Padding widget'),
                      Container(
                        color: Colors.blue[100],
                        child: const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text('Content'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      const Text('⚠️ Container'),
                      Container(
                        color: Colors.orange[100],
                        padding: const EdgeInsets.all(16),
                        child: const Text('Content'),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 3: BOXDECORATION
            // ================================================================
            const SectionTitle('3️⃣ BOXDECORATION'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Radius', style: TextStyle(fontSize: 10)),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.green, width: 3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Border', style: TextStyle(fontSize: 10)),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Shadow', style: TextStyle(fontSize: 10)),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Colors.purple, Colors.pink],
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Gradient', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 4: COMMON CRASH! 🚨
            // ================================================================
            const SectionTitle('4️⃣ COMMON CRASH! 🚨'),
            const SizedBox(height: 8),
            const ErrorCard(
              title: 'ERROR: color + decoration',
              error: '''
// ❌ INI AKAN ERROR!
Container(
  color: Colors.red,  // ← Error!
  decoration: BoxDecoration(
    borderRadius: ...,
  ),
)
              ''',
              solution: '''
// ✅ YANG BENAR:
Container(
  decoration: BoxDecoration(
    color: Colors.red,  // ← Masuk ke dalam
    borderRadius: ...,
  ),
)
              ''',
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 5: CONTOH CARD LENGKAP
            // ================================================================
            const SectionTitle('5️⃣ CONTOH CARD LENGKAP'),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Budi Santoso',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Flutter Developer',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 6: RANGKUMAN
            // ================================================================
            const SectionTitle('📋 RANGKUMAN'),
            const InfoBox('''
┌────────────┬────────────────────────┐
│ Widget     │ Kapan Dipakai          │
├────────────┼────────────────────────┤
│ SizedBox   │ Spasi, ukuran fixed    │
│ Padding    │ Padding saja           │
│ Container  │ Styling lengkap        │
└────────────┴────────────────────────┘

🎯 TIPS SENIOR:
• Spasi? Pakai SizedBox (const)
• Padding only? Pakai Padding widget
• Butuh styling lengkap? Baru Container
• decoration + color? color HARUS di dalam
            '''),
          ],
        ),
      ),
    );
  }
}
