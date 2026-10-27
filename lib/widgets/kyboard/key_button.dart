import 'package:flutter/material.dart';

class KeyButton extends StatelessWidget {
  const KeyButton({super.key, this.number = "", this.chars = ""});

  final String number;
  final String chars;

  @override
  Widget build(BuildContext context) {
    return number == chars
        ? TextButton(
            onPressed: () {},
            child: Text(
              chars,
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          )
        : chars == ""
        ? ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder()),

            child: Text(
              number,
              style: TextStyle(color: Colors.black, fontSize: 23),
            ),
          )
        : ElevatedButton(
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder()),
            onPressed: () {},
            child: Column(
              children: [
                Text(
                  number,
                  style: TextStyle(color: Colors.black, fontSize: 23),
                ),
                Text(
                  chars,
                  style: TextStyle(color: Colors.black, fontSize: 12),
                ),
              ],
            ),
          );
  }
}
