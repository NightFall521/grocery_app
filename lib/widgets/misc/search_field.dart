import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 10,
          ), // right = gap to text
          child: SvgPicture.asset("assets/icons/search.svg"),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        hintText: "Search Store",
      ),
    );
  }
}
