import 'package:flutter/material.dart';

class AppTheme {
  // 1. Colors
  static const List<Color> bgGradientColors = [
    Color(0xFF081423),
    Color(0xFF1E3A5F),
    Color(0xFF2F5D8A),
  ];

  // 2. Reusable Gradient Decoration
  static const BoxDecoration glassBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: bgGradientColors,
    ),
  );

  // 3. Shared Glass Styling
  static BoxDecoration glassDecoration = BoxDecoration(
    color: Colors.white.withOpacity(0.15),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.white.withOpacity(0.3)),
  );
}