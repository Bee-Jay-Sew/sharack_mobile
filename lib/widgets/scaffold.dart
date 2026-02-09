import 'package:flutter/material.dart';
import '../core/theme.dart';

class GlassScaffold extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;

  const GlassScaffold({required this.child, this.appBar, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: AppTheme.glassBackground, // Uses centralized style
        child: SafeArea(child: child),
      ),
    );
  }
}