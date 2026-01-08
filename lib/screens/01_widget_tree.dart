// ============================================================================
// 📹 Video 2.1: Widget Tree & Element Tree
// Durasi: ~8 menit
// ============================================================================
// 🎯 Tujuan: Memahami "Three Trees" di Flutter
// 💡 Kenapa penting? Biar tau kenapa aplikasi bisa lemot
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class WidgetTreeDemo extends StatelessWidget {
  const WidgetTreeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Tree Demo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================================================================
            // BAGIAN 1: KONSEP DASAR
            // ================================================================
            const ContentSection(
              title: 'KONSEP DASAR',
              content: '''
Flutter itu SEMUANYA adalah Widget!
- Text → Widget
- Button → Widget
- Container → Widget
- Bahkan App itu sendiri → Widget

Widget tersusun seperti POHON (Tree) 🌳
              ''',
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 2: THE THREE TREES
            // ================================================================
            const ContentSection(
              title: 'THE THREE TREES 🌳',
              content: '''
1️⃣ WIDGET TREE
   → Blueprint / Cetak biru
   → MURAH, gampang dibuat ulang
   → Immutable (tidak bisa diubah)

2️⃣ ELEMENT TREE  
   → Kerangka / Manajer
   → Menghubungkan Widget ↔ RenderObject
   → Memegang "posisi" di tree

3️⃣ RENDER OBJECT TREE
   → Yang BENERAN ngegambar pixel di layar
   → MAHAL, berat prosesnya
   → Hitung layout, paint, hit testing
              ''',
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 3: VISUALISASI TREE
            // ================================================================
            const SectionTitle('VISUALISASI', color: Colors.blue),
            const SizedBox(height: 8),

            // Contoh Widget Tree sederhana
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Text(
                    'Contoh Widget Tree:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.blue[100],
                    child: const Column(
                      children: [
                        Text('📦 Container (Root)'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('├── 📝 Text'),
                            SizedBox(width: 16),
                            Text('├── 🔘 Button'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 4: KENAPA CONST PENTING?
            // ================================================================
            const ContentSection(
              title: '⭐ KENAPA CONST PENTING?',
              content: '''
Dengan 'const', Flutter tau Widget ini GAK BERUBAH!

Akibatnya:
✅ Element tetap sama (tidak rebuild)
✅ RenderObject tidak perlu repaint
✅ Hasilnya: 60 FPS LANCAR JAYA! 🚀

"Cerewet soal const = Aplikasi smooth"
              ''',
            ),

            const SizedBox(height: 16),

            // Contoh dengan const
            Row(
              children: [
                // ✅ DENGAN CONST - Widget di-cache
                const Expanded(
                  child: Card(
                    color: Colors.green,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.check, color: Colors.white),
                          SizedBox(height: 8),
                          Text(
                            'const Text("Hi")',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                          Text(
                            'Di-cache ✓',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // ❌ TANPA CONST - Widget dibuat baru terus
                Expanded(
                  child: Card(
                    color: Colors.red[400],
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.close, color: Colors.white),
                          SizedBox(height: 8),
                          Text(
                            'Text("Hi")',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                          Text(
                            'Dibuat ulang ✗',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 5: RANGKUMAN
            // ================================================================
            const ContentSection(
              title: '📋 RANGKUMAN',
              content: '''
┌──────────────┬─────────────────────┐
│ Tree         │ Fungsi              │
├──────────────┼─────────────────────┤
│ Widget       │ Blueprint (murah)   │
│ Element      │ Manajer posisi      │
│ RenderObject │ Gambar pixel (mahal)│
└──────────────┴─────────────────────┘

🎯 TIPS SENIOR:
1. Selalu pakai 'const' kalau bisa
2. Widget rebuild = OK (murah)
3. RenderObject rebuild = Hindari!
              ''',
            ),
          ],
        ),
      ),
    );
  }
}
