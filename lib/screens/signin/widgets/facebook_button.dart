import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

//? continue with facebook button

class FacebookButton extends StatelessWidget {
  const FacebookButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF4A66AC),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(19),
        ),
        minimumSize: Size(double.infinity, 67),
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: SvgPicture.asset(
                "assets/facebook.svg",
                width: 28,
                height: 28,
              ),
            ),
            const Text(
              "Continue With Facebook",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
