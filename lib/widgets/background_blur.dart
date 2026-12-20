import 'dart:ui';

import 'package:flutter/material.dart';

class BackgroundBlur extends StatelessWidget {
  const BackgroundBlur({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 414).clamp(0.8, 1.4);

        double s(double value) => value * scale;

        return SizedBox.expand(
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Base background
              Container(color: const Color(0xFFFEFEFE)),

              // Top ambient colors
              Positioned(
                top: s(-100),
                left: s(80),
                child: _blurredBlob(s(200), s(200), const Color(0xFFE9E3D8)),
              ),

              Positioned(
                top: s(-100),
                left: s(100),
                child: _blurredBlob(s(220), s(280), const Color(0xFFD3D3E0)),
              ),

              Positioned(
                top: s(-80),
                right: s(-120),
                child: _blurredBlob(s(260), s(260), const Color(0xFFF3D9DD)),
              ),

              Positioned(
                top: s(40),
                left: s(200),
                child: _blurredBlob(s(100), s(100), const Color(0xFFE3EEE9)),
              ),

              Positioned(
                top: s(-100),
                left: s(-100),
                child: _blurredBlob(s(200), s(200), const Color(0xFFE3EEE9)),
              ),

              // Bottom ambient colors
              Positioned(
                bottom: s(-80),
                left: s(-60),
                child: _blurredBlob(s(300), s(240), const Color(0xFFD3D3E0)),
              ),

              Positioned(
                bottom: s(-100),
                right: s(-100),
                child: _blurredBlob(s(260), s(220), const Color(0xFFF0DDE0)),
              ),

              Positioned(
                bottom: s(-40),
                left: s(100),
                child: _blurredBlob(s(200), s(200), const Color(0xFFE3EEE9)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _blurredBlob(double width, double height, Color color) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }
}
