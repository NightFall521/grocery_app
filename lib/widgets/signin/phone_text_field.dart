import 'package:flutter/material.dart';
import 'package:phone_input/phone_input_package.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneInput(
      key: const Key('phone-field'),
      controller: null,
      initialValue: null,
      shouldFormat: true,
      defaultCountry: IsoCode.US,
      decoration: InputDecoration(border: UnderlineInputBorder()),
      countrySelectorNavigator: CountrySelectorNavigator.bottomSheet(),
      flagShape: BoxShape.rectangle,
      showArrow: false,
      flagSize: 34,
      autofillHints: [AutofillHints.telephoneNumber],
      style: TextStyle(fontWeight: FontWeight.bold),
    );
  }
}
