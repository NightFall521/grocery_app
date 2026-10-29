import 'package:flutter/material.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key, required this.banners});

  //TODO: change to banner datatype
  final String banners;

  @override
  State<BannerWidget> createState() => _BannerState();
}

class _BannerState extends State<BannerWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(widget.banners),
        //TODO: the points
      ],
    );
  }
}
