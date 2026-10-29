import 'package:flutter/material.dart';

class OrderCounterButton extends StatelessWidget {
  const OrderCounterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: () {}, icon: Icon(Icons.minimize)),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: TextField(
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),
        ),
        IconButton(onPressed: () {}, icon: Icon(Icons.add)),
      ],
    );
  }
}
