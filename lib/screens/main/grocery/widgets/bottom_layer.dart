import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/grocery/widgets/bottom_layer/top_container.dart';

class BottomLayer extends StatelessWidget {
  const BottomLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 371, child: TopContainer()),
        Spacer(flex: 508),
      ],
    );
  }
}
