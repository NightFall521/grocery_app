import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/screens/main/grocery/widgets/content_layer/expandable_widget.dart';
import 'package:grocery_app/screens/main/grocery/widgets/content_layer/top_container_content.dart';
import 'package:grocery_app/widgets/common/main_button.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/sub_title_text.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';
import 'package:grocery_app/widgets/components/grocery/order_counter_button.dart';

//? groceries content layer, has infos, image, rating...

class ContentLayer extends StatelessWidget {
  const ContentLayer({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(flex: 8),
          //? image section
          Expanded(
            flex: 319,
            child: TopContainerContent(path: grocery.pictureURI),
          ),
          //? infos section
          Expanded(
            flex: 402,
            child: Padding(
              padding: const EdgeInsets.only(left: 30, bottom: 20, right: 25),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    //? grocery name
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(text: grocery.title),
                        //? like button
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border),
                        ),
                      ],
                    ),
                    //? quantity
                    SubTitleText(text: grocery.subtitle),
                    //? price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OrderCounterButton(),
                        TitleText(
                          text: "\$${grocery.price.toStringAsFixed(2)}",
                          fontWeight: FontWeight.w700,
                        ),
                      ],
                    ),

                    SizedBox(height: 30),
                    MyDivider(),

                    //? description
                    ExpandableSection(
                      title: "Product Detail",
                      child: Text(
                        "Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7C7C7C),
                          fontWeight: FontWeight.w500,
                          height: 1.6,
                        ),
                      ),
                    ),

                    //? nutritions
                    ExpandableSection(
                      title: "Nutritions",
                      trailing: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Color(0xFFEBEBEB),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "100gr",
                          style: TextStyle(
                            color: Color(0xFF7C7C7C),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      child: SizedBox(),
                    ),

                    //? rating section
                    ExpandableSection(
                      title: "Review",
                      trailing: RatingBarIndicator(
                        rating: 4.5,
                        itemCount: 5,
                        itemSize: 20,

                        itemPadding: const EdgeInsets.only(right: 1),
                        itemBuilder: (context, index) =>
                            const Icon(Icons.star, color: Color(0xFFFF6347)),
                      ),
                      child: SizedBox(),
                    ),
                  ],
                ),
              ),
            ),
          ),

          //? action button
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 25),
            child: MainButton(text: "Add To Basket", onPressed: () {}),
          ),
          Spacer(flex: 20),
        ],
      ),
    );
  }
}
