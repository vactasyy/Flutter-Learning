// ============================================================================
// 📹 Video 2.7: Input Widgets (TextField, Form, Validation)
// Durasi: ~12 menit
// ============================================================================
// 🎯 Tujuan: Menguasai input user dan validasi form
// 💡 Penting: Persiapan untuk form login/register
// ============================================================================

import 'package:flutter/material.dart';
import '../components/components.dart';

class InputWidgetsDemo extends StatefulWidget {
  const InputWidgetsDemo({super.key});

  @override
  State<InputWidgetsDemo> createState() => _InputWidgetsDemoState();
}

class _InputWidgetsDemoState extends State<InputWidgetsDemo> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  String _inputValue = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Widgets'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================================================================
            // BAGIAN 1: TEXTFIELD DASAR
            // ================================================================
            const SectionTitle('1️⃣ TEXTFIELD DASAR'),
            const SizedBox(height: 8),

            TextField(
              decoration: const InputDecoration(
                labelText: 'Nama',
                hintText: 'Masukkan nama kamu',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              onChanged: (value) => setState(() => _inputValue = value),
            ),

            const SizedBox(height: 8),
            Text('Nilai input: $_inputValue'),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 2: TEXTFIELD DENGAN CONTROLLER
            // ================================================================
            const SectionTitle('2️⃣ TEXTFIELD + CONTROLLER'),
            const InfoBox('''
Controller = Cara "mengontrol" TextField

Kegunaan:
• Ambil nilai input
• Set nilai dari code
• Listen perubahan

⚠️ WAJIB dispose di dispose()!
            '''),

            const SizedBox(height: 8),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama (dengan controller)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Nama: ${_nameController.text}')),
                    );
                  },
                  child: const Text('Ambil Nilai'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _nameController.text = 'Nilai dari Code',
                  child: const Text('Set Nilai'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _nameController.clear(),
                  child: const Text('Clear'),
                ),
              ],
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 3: INPUT TYPES
            // ================================================================
            const SectionTitle('3️⃣ TIPE INPUT'),
            const SizedBox(height: 8),

            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 12),

            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Nomor HP',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 4: FORM + VALIDATION
            // ================================================================
            const SectionTitle('4️⃣ FORM + VALIDATION'),
            const InfoBox('''
Form = Grup TextField yang bisa divalidasi

Komponen:
• Form widget (pembungkus)
• GlobalKey<FormState> (untuk akses state)
• TextFormField (bukan TextField!)
• validator function
            '''),

            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }
                      if (!value.contains('@')) {
                        return 'Format email tidak valid';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password tidak boleh kosong';
                      }
                      if (value.length < 6) {
                        return 'Password minimal 6 karakter';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Form valid! Proses login...'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('LOGIN'),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            // ================================================================
            // BAGIAN 5: RANGKUMAN
            // ================================================================
            const SectionTitle('📋 RANGKUMAN'),
            const InfoBox('''
┌─────────────────┬──────────────────────────┐
│ Widget          │ Kapan Dipakai            │
├─────────────────┼──────────────────────────┤
│ TextField       │ Input sederhana          │
│ TextFormField   │ Input dalam Form         │
│ Form            │ Grup input + validasi    │
│ Controller      │ Kontrol value dari code  │
└─────────────────┴──────────────────────────┘

Keyboard Types:
• TextInputType.text (default)
• TextInputType.emailAddress
• TextInputType.number
• TextInputType.phone
• TextInputType.multiline

🎯 TIPS SENIOR:
1. SELALU dispose controller di dispose()
2. Pakai Form + TextFormField untuk validasi
3. validator return null = valid
4. validator return String = error message
            '''),
          ],
        ),
      ),
    );
  }
}
