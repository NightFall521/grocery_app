import 'dart:ui';

import 'package:flutter/material.dart';

class BlurBackgroundScreen extends StatelessWidget {
  const BlurBackgroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // Base background
            Container(color: const Color(0xFFFEFEFE)),

            // Top ambient colors
            Positioned(
              top: -100,
              left: -100,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 65, sigmaY: 65),
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFE9E3D8),
                  ),
                ),
              ),
            ),

            Positioned(
              top: -80,
              right: -120,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF3D9DD),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 40,
              left: 100,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFE3EEE9),
                  ),
                ),
              ),
            ),

            // Bottom keyboard background
            Positioned(
              bottom: -80,
              left: -60,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 65, sigmaY: 65),
                child: Container(
                  width: 300,
                  height: 240,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFDCDCE5),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: -100,
              right: -100,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 75, sigmaY: 75),
                child: Container(
                  width: 260,
                  height: 220,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF0DDE0),
                  ),
                ),
              ),
            ),
            // Your actual screen content goes here
          ],
        ),
      ),
    );
  }
}
