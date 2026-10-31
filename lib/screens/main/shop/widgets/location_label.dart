import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

class LocationLabel extends StatelessWidget {
  const LocationLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_on),
          TitleText(
            text: "Dhaka, Banassre",
            color: Color(0xFF4C4F4D),
            fontSize: 18,
          ),
        ],
      ),
    );
  }
}
