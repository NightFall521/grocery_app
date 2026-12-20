import 'dart:ui';

import 'package:flutter/material.dart';

class BlurBackgroundScreen extends StatelessWidget {
  const BlurBackgroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base background
        Container(color: const Color(0xFFFEFEFE)),

        // Top ambient colors
        Positioned(
          top: -100,
          left: -100,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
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
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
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
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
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
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
            child: Container(
              width: 300,
              height: 240,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFD3D3E0),
              ),
            ),
          ),
        ),

        Positioned(
          bottom: -100,
          right: -100,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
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

        Positioned(
          bottom: -40,
          left: 100,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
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
        // Your actual screen content goes here
      ],
    );
  }
}
