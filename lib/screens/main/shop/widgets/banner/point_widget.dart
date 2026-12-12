import 'package:flutter/material.dart';

//? this widget is used to make the progressPoints for banners

class PointWidget extends StatelessWidget {
  const PointWidget({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return selected
        //? the highlighted dot (it is a rectangle here)
        ? Container(
            width: 17,
            height: 5,
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Color(0xFF53B175),
            ),
          )
        //? the normal dot (not highlighted)
        : Container(
            width: 5,
            height: 5,
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey,
            ),
          );
  }
}
