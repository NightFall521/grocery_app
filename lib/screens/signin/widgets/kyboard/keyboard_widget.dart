import 'package:flutter/material.dart';
import 'package:grocery_app/screens/signin/widgets/kyboard/key_button.dart';

//? custom phone keyboard

// [("0": "")] and [("⌫": "⌫"), ("#": "#")] are different to get different button styles
const Map<String, String> phoneKeyboard = {
  "1": '',
  "2": 'ABC',
  "3": 'DEF',
  "4": 'GHI',
  "5": 'JKL',
  "6": 'MNO',
  "7": 'PQRS',
  "8": 'TUV',
  "9": 'WXYZ',
  "#": "#",
  "0": '',
  "⌫": "⌫",
};

class KeyboardWidget extends StatelessWidget {
  const KeyboardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      color: Colors.grey[900]!.withOpacity(0.1),
      child: GridView(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
          childAspectRatio: 120 / 50,
        ),
        children: phoneKeyboard.entries
            .map((entry) => KeyButton(number: entry.key, chars: entry.value))
            .toList(),
      ),
    );
  }
}
