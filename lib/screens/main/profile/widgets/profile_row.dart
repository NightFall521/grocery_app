import 'package:flutter/material.dart';
import 'package:grocery_app/consts.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? profile infos header

class ProfileRow extends StatelessWidget {
  const ProfileRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, top: 20, bottom: 25, right: 20),
      child: Row(
        children: [
          //? user photo
          CircleAvatar(
            radius: 32,
            backgroundImage: AssetImage("assets/profile.png"),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //? name
                  TitleText(
                    text: "Afsar Hossen",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 10),
                  //? edit button
                  InkWell(
                    onTap: () {},
                    child: Icon(Icons.edit_outlined, color: primaryColor),
                  ),
                ],
              ),
              //? email
              TitleText(
                text: "Imshuvo97@gmail.com",
                fontSize: 16,
                color: Color(0xFF7C7C7C),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
