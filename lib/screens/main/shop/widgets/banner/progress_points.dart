import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/shop/widgets/banner/point_widget.dart';

//? progress points for banners
class ProgressPoints extends StatelessWidget {
  const ProgressPoints({
    super.key,
    required this.n,
    required this.selectedIndex,
  });

  final int n;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //? generate points
          for (int i = 0; i < n; i++) PointWidget(selected: i == selectedIndex),
        ],
      ),
    );
  }
}
