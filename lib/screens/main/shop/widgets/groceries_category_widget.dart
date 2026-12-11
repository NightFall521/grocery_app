import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? the shop screen's groceries section's grocery categories big tag

class GroceriesCategoryWidget extends StatelessWidget {
  const GroceriesCategoryWidget({
    super.key,
    required this.imagePath,
    required this.color,
    required this.name,
  });
  final String imagePath;
  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        //? colored container
        color: color.withOpacity(0.15),
      ),
      child: Row(
        spacing: 15,
        children: [
          //? leading image
          Image.asset(imagePath),
          //? name of the category
          SizedBox(
            width: 120,
            child: TitleText(
              text: name,
              color: Color(0xFF3E423F),
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
