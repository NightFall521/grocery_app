import 'package:flutter/material.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/grocery/grocery_item_screen.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

class GroceryRow extends StatelessWidget {
  const GroceryRow({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(grocery.pictureURI, height: 64, width: 80),
              SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(
                          text: grocery.title,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          gap: 0.1,
                        ),
                      ],
                    ),

                    TitleText(
                      text: grocery.subtitle,
                      color: Color(0xFF7C7C7C),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),

              TitleText(
                text: "\$${grocery.price.toStringAsFixed(2)}",
                fontSize: 16,
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => GroceryItemScreen(grocery: grocery),
                  ),
                ),
                icon: Icon(Icons.arrow_forward_ios),
              ),
            ],
          ),
        ),
        MyDivider(),
      ],
    );
  }
}
