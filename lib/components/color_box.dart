// Komponen kotak berwarna untuk demo layout
import 'package:flutter/material.dart';

class ColorBox extends StatelessWidget {
  final String text;
  final Color color;
  final double width;
  final double height;

  const ColorBox({
    super.key,
    required this.text,
    required this.color,
    this.width = 40,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: color,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class WideColorBox extends StatelessWidget {
  final String text;
  final Color color;
  final double width;
  final double height;

  const WideColorBox({
    super.key,
    required this.text,
    required this.color,
    this.width = 120,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: color,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}
