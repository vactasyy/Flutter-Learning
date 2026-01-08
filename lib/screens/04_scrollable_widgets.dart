// ============================================================================
// 📹 Video 2.4: Scrollable Widgets (ListView & GridView)
// Durasi: ~12 menit
// ============================================================================
// 🎯 Tujuan: Menangani data banyak dengan efisien
// 💡 Senior Tips: Selalu pakai .builder untuk data dari API!
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class ScrollableWidgetsDemo extends StatelessWidget {
  const ScrollableWidgetsDemo({super.key});

  static const List<String> items = [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
    'Item 6',
    'Item 7',
    'Item 8',
    'Item 9',
    'Item 10',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Scrollable Widgets'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'ListView'),
              Tab(text: 'ListView.builder'),
              Tab(text: 'GridView'),
              Tab(text: 'Common Error'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildListViewTab(),
            _buildListViewBuilderTab(),
            _buildGridViewTab(),
            _buildCommonErrorTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildListViewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WarningBox('''
⚠️ ListView() BIASA

Render SEMUA item sekaligus!
Bahaya kalau datanya 1000+ item.
Bisa bikin HP lag/crash.
          '''),

          const SizedBox(height: 16),
          const Text(
            'Contoh ListView():',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Container(
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              padding: const EdgeInsets.all(8),
              children: items
                  .map(
                    (item) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.star),
                        title: Text(item),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          const SizedBox(height: 16),
          const InfoBox('''
📝 KAPAN PAKAI ListView() BIASA?
• Data sedikit (< 20 item)
• Item statis (hardcoded)
• SingleChildScrollView juga OK
          '''),
        ],
      ),
    );
  }

  Widget _buildListViewBuilderTab() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.green[50],
          child: const Text(
            '✅ ListView.builder = LAZY LOADING\nHanya render item yang TERLIHAT di layar!',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: 50,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text('Item ${index + 1}'),
                  subtitle: const Text('Hanya di-render saat terlihat'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            },
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.grey[100],
          child: const Text(
            '🎯 TIPS: Selalu pakai .builder atau .separated\nuntuk data dinamis dari API!',
            style: TextStyle(fontFamily: 'monospace', fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildGridViewTab() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.purple[50],
          child: const Text(
            '📱 GridView = Tampilan Grid/Kotak\nCocok untuk: galeri, produk, thumbnail',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            itemCount: 20,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.primaries[index % Colors.primaries.length],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCommonErrorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ErrorCard(
            title: 'ERROR: ListView dalam Column',
            error: '''
Column(
  children: [
    Text('Header'),
    ListView(...),  // ❌ CRASH!
  ],
)

Error: "Unbounded height"
Column punya tinggi tak terbatas,
ListView juga mau tinggi tak terbatas.
Bentrok!
            ''',
            solution: '''
✅ SOLUSI 1: Bungkus dengan Expanded

Column(
  children: [
    Text('Header'),
    Expanded(
      child: ListView(...),  // ✅ OK!
    ),
  ],
)

✅ SOLUSI 2: Pakai shrinkWrap

ListView(
  shrinkWrap: true,  // ⚠️ Hati-hati performa
  physics: NeverScrollableScrollPhysics(),
)
            ''',
          ),

          const SizedBox(height: 16),

          const ErrorCard(
            title: 'ERROR: Nested scroll sama arah',
            error: '''
ListView(  // Vertikal
  children: [
    ListView(...),  // Vertikal juga ❌
  ],
)

Bentrok scroll direction!
            ''',
            solution: '''
✅ SOLUSI:
• Beda arah (satu vertikal, satu horizontal)
• Atau pakai shrinkWrap + NeverScrollable
            ''',
          ),

          const SizedBox(height: 24),
          const InfoBox('''
📋 RANGKUMAN SCROLLABLE WIDGETS:

┌──────────────────┬──────────────────────┐
│ Widget           │ Kapan Dipakai        │
├──────────────────┼──────────────────────┤
│ ListView()       │ Data sedikit (< 20)  │
│ ListView.builder │ Data banyak (API) ✅ │
│ GridView.builder │ Grid layout (produk) │
│ SingleChildScroll│ Form, konten pendek  │
└──────────────────┴──────────────────────┘
          '''),
        ],
      ),
    );
  }
}
