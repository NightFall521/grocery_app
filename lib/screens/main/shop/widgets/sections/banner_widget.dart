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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //? swipe right, swipe left...
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;

        setState(() {
          if (velocity < 0) {
            // Swipe left -> next
            index = (index + 1) % widget.banners.length;
          } else if (velocity > 0) {
            // Swipe right -> previous
            index = (index - 1 + widget.banners.length) % widget.banners.length;
          }
        });
      },
      child: Stack(
        children: [
          Image.asset(widget.banners[index]),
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
      ),
    );
  }
}
