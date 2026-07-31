import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Automatically navigate to MainNavigationScreen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      // Replace with your main navigation route name if needed
      Navigator.pushReplacementNamed(context, '/main'); 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F141C), // Deep dark navy background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Center Logo Icon
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: const Color(0xFF1EADFF), // Bright blue background
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Text(
                  'MI',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Monospace Subtitle Text
            const Text(
              '<FlutterDeveloper />',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 16,
                color: Color(0xFF7E8B9B),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 28),

            // 3 Animated/Static Loading Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1EADFF), // Active cyan dot
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2C3545), // Inactive dot
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2C3545), // Inactive dot
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}