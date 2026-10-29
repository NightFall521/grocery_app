import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/screen_specific/grocery_screen/top_container.dart';

class BottomLayer extends StatelessWidget {
  const BottomLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 371, child: TopContainer()),
        Expanded(flex: 508, child: SizedBox()),
      ],
    );
  }
}
