import 'package:flutter/material.dart';
import 'package:grocery_app/screens/main/profile/widgets/option_tile.dart';
import 'package:grocery_app/screens/main/profile/widgets/profile_row.dart';

//? profile screen, allows navigation to configs pages and viewing orders...

//? all the navigation options
const items = [
  ("Orders", Icons.shopping_bag_outlined, Placeholder()),
  ("My Details", Icons.note_outlined, Placeholder()),
  ("Delivery Address", Icons.location_on_outlined, Placeholder()),
  ("Payment Methods", Icons.payment_outlined, Placeholder()),
  ("Promo Card", Icons.airplane_ticket_outlined, Placeholder()),
  ("Notifications", Icons.notifications_outlined, Placeholder()),
  ("Help", Icons.help_outline, Placeholder()),
  ("About", Icons.info_outline, Placeholder()),
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            //? profile infos section
            ProfileRow(),
            //? nav tiles
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) => OptionTile(item: items[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
