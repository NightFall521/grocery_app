import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_app/consts.dart';

const minCount = 1;
const maxCount = 200;

class OrderCounterButton extends StatefulWidget {
  const OrderCounterButton({super.key});

  @override
  State<OrderCounterButton> createState() => _OrderCounterButtonState();
}

class _OrderCounterButtonState extends State<OrderCounterButton> {
  final TextEditingController controller = TextEditingController(text: '1');

  int get quantity => int.tryParse(controller.text) ?? 1;

  void updateQuantity(int value) {
    if (value < 1) return;

    controller.text = value.toString();
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: controller.text.length),
    );

    setState(() {});
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: quantity > minCount
              ? () => updateQuantity(quantity - 1)
              : null,
          style: const ButtonStyle(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          icon: const Icon(Icons.remove),
          color: quantity > minCount ? primaryColor : Colors.grey,
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.only(top: 20, bottom: 20, right: 10),
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
        ),

        SizedBox(
          width: 42,
          height: 42,
          child: TextField(
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
              TextInputFormatter.withFunction((oldValue, newValue) {
                if (newValue.text.isEmpty) return newValue;

                final value = int.tryParse(newValue.text);

                if (value == null || value < minCount) {
                  return TextEditingValue(text: "$minCount");
                }
                if (value > maxCount) {
                  return TextEditingValue(text: "$maxCount");
                }

                return newValue;
              }),
            ],
            controller: controller,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),

        IconButton(
          onPressed: quantity < maxCount
              ? () => updateQuantity(quantity + 1)
              : null,
          icon: const Icon(Icons.add),
          color: quantity < maxCount ? primaryColor : Colors.grey,
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.only(left: 10, top: 20, bottom: 20, right: 10),
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
        ),
      ],
    );
  }
}
