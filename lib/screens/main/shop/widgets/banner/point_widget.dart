import 'package:flutter/material.dart';

class PointWidget extends StatelessWidget {
  const PointWidget({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return selected
        ? Container(
            width: 17,
            height: 5,
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Color(0xFF53B175),
            ),
          )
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
