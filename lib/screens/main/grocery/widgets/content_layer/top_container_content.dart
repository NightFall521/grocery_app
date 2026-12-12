import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grocery_app/widgets/common/my_back_button.dart';

//? top container that has the image

class TopContainerContent extends StatelessWidget {
  const TopContainerContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyBackButton(),
              InkWell(
                onTap: () {},
                child: SvgPicture.asset("assets/icons/share.svg"),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42),
          child: Image.asset("assets/groceries/apple.png"),
        ),
      ],
    );
  }
}
