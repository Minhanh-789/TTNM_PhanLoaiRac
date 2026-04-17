import 'dart:async';
import 'package:flutter/material.dart';

import 'opening_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();

    /// ⏱️ sau 3s → vào app
    Future.delayed(const Duration(seconds: 2), () {
  if (!mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => const OpeningScreen()),
    (route) => false,
  );
});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _dot(double delay, Color color) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        final value = (_controller.value + delay) % 1;

        double scale = 0.5 + (value * 0.8);
        double opacity = 0.3 + value;

        return Opacity(
          opacity: opacity.clamp(0.3, 1),
          child: Transform.scale(
            scale: scale,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF37ADA0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// ===== DOT LOADING =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(0.0, const Color(0xFF8BC34A)),
                const SizedBox(width: 12),
                _dot(0.2, const Color(0xFF689F38)),
                const SizedBox(width: 12),
                _dot(0.4, const Color(0xFF2E7D32)),
                const SizedBox(width: 12),
                _dot(0.6, const Color(0xFF1B5E20)),
              ],
            ),

            const SizedBox(height: 30),

            /// ===== TEXT =====
            const Text(
              'Đang tải',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}