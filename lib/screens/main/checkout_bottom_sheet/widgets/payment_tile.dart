import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';
import 'package:grocery_app/widgets/common/text/title_text.dart';

//? info tile for payment bottom sheet
class PaymentTile extends StatelessWidget {
  const PaymentTile({super.key, required this.item});

  final (String, dynamic, VoidCallback) item;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const MyDivider(),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            title: TitleText(
              text: item.$1,
              fontSize: 18,
              gap: 0,
              color: Color(0xFF7C7C7C),
            ),
            onTap: item.$3,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                item.$2.runtimeType == String
                    ? TitleText(text: item.$2, fontSize: 16, gap: 0)
                    : item.$2,
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ),

        const MyDivider(),
      ],
    );
  }
}
