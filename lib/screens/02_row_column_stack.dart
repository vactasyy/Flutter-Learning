// ============================================================================
// 📹 Video 2.2: Row, Column, & Stack
// Durasi: ~12 menit
// ============================================================================
// 🎯 Tujuan: Menguasai 3 layout widget yang dipakai 90% di semua UI
// 💡 Kesalahan Umum: MainAxis vs CrossAxis sering ketuker
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class RowColumnStackDemo extends StatefulWidget {
  const RowColumnStackDemo({super.key});

  @override
  State<RowColumnStackDemo> createState() => _RowColumnStackDemoState();
}

class _RowColumnStackDemoState extends State<RowColumnStackDemo> {
  bool showOverflowError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Row, Column, Stack'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================================================================
            // BAGIAN 1: COLUMN (Vertikal ↓)
            // ================================================================
            const SectionTitle('1️⃣ COLUMN (Susun Vertikal ↓)'),
            const SizedBox(height: 8),

            Container(
              height: 150,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ColorBox(text: '1', color: Colors.red),
                  ColorBox(text: '2', color: Colors.green),
                  ColorBox(text: '3', color: Colors.blue),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const InfoBox('''
📝 COLUMN:
• MainAxis = Vertikal (↓)
• CrossAxis = Horizontal (←→)
• mainAxisAlignment: spaceEvenly
• crossAxisAlignment: center
            '''),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 2: ROW (Horizontal →)
            // ================================================================
            const SectionTitle('2️⃣ ROW (Susun Horizontal →)'),
            const SizedBox(height: 8),

            Container(
              height: 80,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ColorBox(text: 'A', color: Colors.orange),
                  ColorBox(text: 'B', color: Colors.purple),
                  ColorBox(text: 'C', color: Colors.teal),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const InfoBox('''
📝 ROW:
• MainAxis = Horizontal (→)
• CrossAxis = Vertikal (↑↓)
• mainAxisAlignment: spaceAround
• crossAxisAlignment: center
            '''),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 3: OVERFLOW ERROR! 🚨
            // ================================================================
            const SectionTitle('3️⃣ OVERFLOW ERROR! 🚨'),
            const SizedBox(height: 8),

            ElevatedButton.icon(
              onPressed: () =>
                  setState(() => showOverflowError = !showOverflowError),
              icon: Icon(showOverflowError ? Icons.healing : Icons.warning),
              label: Text(showOverflowError ? 'Fix Error' : 'Tunjukkan Error'),
              style: ElevatedButton.styleFrom(
                backgroundColor: showOverflowError ? Colors.green : Colors.red,
                foregroundColor: Colors.white,
              ),
            ),

            const SizedBox(height: 8),

            Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: showOverflowError ? Colors.green : Colors.red,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: showOverflowError
                  ? const Row(
                      children: [
                        Expanded(
                          child: WideColorBox(
                            text: 'Item 1',
                            color: Colors.red,
                          ),
                        ),
                        Expanded(
                          child: WideColorBox(
                            text: 'Item 2',
                            color: Colors.green,
                          ),
                        ),
                        Expanded(
                          child: WideColorBox(
                            text: 'Item 3',
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    )
                  : const Row(
                      children: [
                        WideColorBox(text: 'Item 1 Panjang', color: Colors.red),
                        WideColorBox(
                          text: 'Item 2 Panjang',
                          color: Colors.green,
                        ),
                        WideColorBox(
                          text: 'Item 3 Panjang',
                          color: Colors.blue,
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 8),
            const InfoBox('''
⚠️ OVERFLOW = Garis kuning-hitam!
Penyebab: Konten lebih lebar dari layar

✅ SOLUSI:
1. Bungkus dengan Expanded
2. Bungkus dengan Flexible
3. Ganti ke Scrollable widget
            '''),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 4: EXPANDED vs FLEXIBLE
            // ================================================================
            const SectionTitle('4️⃣ EXPANDED vs FLEXIBLE'),
            const SizedBox(height: 8),

            const Text('Expanded: Ambil SEMUA sisa ruang'),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(width: 60, height: 40, color: Colors.grey),
                Expanded(child: Container(height: 40, color: Colors.blue)),
              ],
            ),

            const SizedBox(height: 16),

            const Text('Flexible: Ambil secukupnya saja'),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(width: 60, height: 40, color: Colors.grey),
                Flexible(
                  child: Container(
                    height: 40,
                    color: Colors.green,
                    child: const Text('Isi'),
                  ),
                ),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 5: STACK (Tumpuk-menumpuk)
            // ================================================================
            const SectionTitle('5️⃣ STACK (Tumpuk-menumpuk)'),
            const SizedBox(height: 8),

            SizedBox(
              height: 150,
              width: double.infinity,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(child: Text('Background (Layer 1)')),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.blue,
                      child: const Center(
                        child: Text(
                          'Top Left',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.red,
                      child: const Center(
                        child: Text(
                          'Bottom Right',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '3',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const InfoBox('''
📝 STACK:
• Menumpuk widget dari bawah ke atas
• Pakai Positioned untuk atur posisi
• Cocok untuk: badge, overlay, gambar berlapis
            '''),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 6: RANGKUMAN
            // ================================================================
            const SectionTitle('📋 RANGKUMAN'),
            const InfoBox('''
┌──────────┬─────────────────────────┐
│ Widget   │ Fungsi                  │
├──────────┼─────────────────────────┤
│ Column   │ Susun vertikal (↓)      │
│ Row      │ Susun horizontal (→)    │
│ Stack    │ Tumpuk (layers)         │
│ Expanded │ Ambil semua sisa ruang  │
│ Flexible │ Ambil secukupnya        │
└──────────┴─────────────────────────┘

🎯 TIPS:
• Column/Row overflow? Pakai Expanded!
• Butuh layer? Pakai Stack + Positioned
            '''),
          ],
        ),
      ),
    );
  }
}
