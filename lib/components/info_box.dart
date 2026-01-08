// Komponen reusable untuk menampilkan info box dengan text monospace
import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  final String text;
  final double? fontSize;

  const InfoBox(this.text, {super.key, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text.trim(),
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: fontSize ?? 11,
          height: 1.5,
        ),
      ),
    );
  }
}
