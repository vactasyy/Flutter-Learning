// Komponen reusable untuk content section dengan judul dan konten
import 'package:flutter/material.dart';

class ContentSection extends StatelessWidget {
  final String title;
  final String content;
  final Color? titleColor;

  const ContentSection({
    super.key,
    required this.title,
    required this.content,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: titleColor ?? Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
        if (content.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Text(
              content.trim(),
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
      ],
    );
  }
}
