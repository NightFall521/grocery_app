import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/shop/widgets/banner/progress_points.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key, required this.banners});

  final List<String> banners;

  @override
  State<BannerWidget> createState() => _BannerState();
}

class _BannerState extends State<BannerWidget> {
  int index = 0;
  double dragOffset = 0;
  Timer? autoSwipeTimer;

  @override
  void initState() {
    super.initState();
    startAutoSwipe();
  }

  void startAutoSwipe() {
    autoSwipeTimer?.cancel();

    autoSwipeTimer = Timer.periodic(const Duration(seconds: 7), (_) {
      if (!mounted || widget.banners.isEmpty) return;

      setState(() {
        index = (index + 1) % widget.banners.length;
        dragOffset = 0;
      });
    });
  }

  @override
  void dispose() {
    autoSwipeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onHorizontalDragUpdate: (details) {
            setState(() {
              dragOffset += details.delta.dx;
            });
          },
          onHorizontalDragEnd: (details) {
            startAutoSwipe();
            final width = context.size!.width;

            setState(() {
              if (dragOffset.abs() > width * 0.2) {
                if (dragOffset < 0) {
                  index = (index + 1) % widget.banners.length;
                } else {
                  index =
                      (index - 1 + widget.banners.length) %
                      widget.banners.length;
                }
              }

              dragOffset = 0;
            });
          },
          child: Transform.translate(
            offset: Offset(dragOffset, 0),
            child: Image.asset(widget.banners[index]),
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ProgressPoints(
              n: widget.banners.length,
              selectedIndex: index,
            ),
          ),
        ),
      ],
    );
  }
}
