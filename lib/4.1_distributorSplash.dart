import 'package:flutter/material.dart';
import '5_distributorDashboard.dart';

class DistributorSplash extends StatefulWidget {
  const DistributorSplash({Key? key}) : super(key: key);

  @override
  State<DistributorSplash> createState() => _DistributorSplashState();
}

class _DistributorSplashState extends State<DistributorSplash>
    with SingleTickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1.5),
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _slideController.forward().then((_) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const DistributorDashboard(),
            ),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF21277B),
      body: Center(
        child: SlideTransition(
          position: _slideAnimation,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(
                Icons.business,
                size: 100,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
