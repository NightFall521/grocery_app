import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? profile screen's navigation tile

class OptionTile extends StatelessWidget {
  const OptionTile({super.key, required this.item});
  final dynamic item;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MyDivider(),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            title: TitleText(text: item.$1, fontSize: 18, gap: 0),
            leading: Icon(item.$2),
            onTap: () {
              // navigate to the specified screen
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => item.$3));
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ),
        MyDivider(),
      ],
    );
  }
}
