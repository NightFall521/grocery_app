import 'package:flutter/material.dart';

//? keys for the custom keyboard

class KeyButton extends StatelessWidget {
  const KeyButton({super.key, this.number = "", this.chars = ""});

  final String number;
  final String chars;

  @override
  Widget build(BuildContext context) {
    return number == chars
        //? transparent style
        ? TextButton(
            onPressed: () {},
            child: Text(
              chars,
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          )
        : chars == ""
        //? white button style, number only
        ? ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder()),

            child: Text(
              number,
              style: TextStyle(color: Colors.black, fontSize: 23),
            ),
          )
        //? white button style, numbers and chars in one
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
