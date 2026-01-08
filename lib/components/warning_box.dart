// Komponen reusable untuk menampilkan warning box
import 'package:flutter/material.dart';

class WarningBox extends StatelessWidget {
  final String text;
  final Color? borderColor;
  final Color? backgroundColor;

  const WarningBox(
    this.text, {
    super.key,
    this.borderColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.orange[50],
        border: Border.all(color: borderColor ?? Colors.orange),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text.trim(), style: const TextStyle(fontSize: 13)),
    );
  }
}
