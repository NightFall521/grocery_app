import 'package:flutter/material.dart';

class Spacer extends StatelessWidget {
  const Spacer({super.key, required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    return Expanded(flex: value, child: SizedBox());
  }
}
