// Komponen reusable untuk lifecycle step card
import 'package:flutter/material.dart';

class LifecycleStepCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String content;
  final Color color;

  const LifecycleStepCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, color: color),
          ),
          Text(subtitle, style: const TextStyle(fontSize: 12)),
          const Divider(height: 12),
          Text(content, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}
