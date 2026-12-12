import 'package:flutter/material.dart';
import 'package:phone_input/phone_input_package.dart';

//? phone input field

class PhoneTextField extends StatelessWidget {
  final bool interactive;

  const PhoneTextField({super.key, this.interactive = true});

  @override
  Widget build(BuildContext context) {
    return PhoneInput(
      key: const Key('phone-field'),
      controller: null,
      initialValue: null,
      shouldFormat: true,
      countryCodeStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 18,
      ),
      defaultCountry: IsoCode.US,
      decoration: const InputDecoration(border: UnderlineInputBorder()),
      countrySelectorNavigator: CountrySelectorNavigator.bottomSheet(),
      isCountrySelectionEnabled: interactive,
      flagShape: BoxShape.rectangle,
      showArrow: false,
      flagSize: 34,
      autofillHints: const [AutofillHints.telephoneNumber],
      enabled: interactive,
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }
}
