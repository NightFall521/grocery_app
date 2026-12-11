import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/shop/widgets/banner/progress_points.dart';

//? the shop screen's banner section

//? This widget contains banners that informs the user of any promotions
//? or important announcements, the specific usage can be discussed
//? with the client

const int bannerAutoSwipeDuration = 7;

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

  //? periodic swipe to next banner item
  void startAutoSwipe() {
    autoSwipeTimer?.cancel();

    autoSwipeTimer = Timer.periodic(
      const Duration(seconds: bannerAutoSwipeDuration),
      (_) {
        if (!mounted || widget.banners.isEmpty) return;

        setState(() {
          index = (index + 1) % widget.banners.length;
          dragOffset = 0;
        });
      },
    );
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
          //? this happens when you are still swiping
          onHorizontalDragUpdate: (details) {
            // value change to drag in the direction of the swipe
            setState(() {
              dragOffset += details.delta.dx;
            });
          },
          //? this happens on swipe end
          onHorizontalDragEnd: (details) {
            startAutoSwipe();
            final width = context.size!.width;

            // change the banner shown based on swipe direction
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
            //? the banner content
            child: Image.asset(widget.banners[index]),
          ),
        ),

        //? the progress points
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
