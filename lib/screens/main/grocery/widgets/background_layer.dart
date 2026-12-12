import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/grocery/widgets/background_layer/top_container.dart';

//? background layer, visuals layer

class BackgroundLayer extends StatelessWidget {
  const BackgroundLayer({super.key});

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
