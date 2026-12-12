import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/common/my_divider.dart';

//? expandable sections that have lots of infos in them, think descriptions...
//? used in grocery item screen

class ExpandableSection extends StatefulWidget {
  const ExpandableSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.initiallyExpanded = false,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final bool initiallyExpanded;

  @override
  State<ExpandableSection> createState() => _ExpandableSectionState();
}

class _ExpandableSectionState extends State<ExpandableSection> {
  late bool isExpanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //? section's header
        InkWell(
          onTap: () {
            // toggle the expandable's state
            setState(() => isExpanded = !isExpanded);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                //? section name
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0,
                  ),
                ),

                const Spacer(),

                //? trailing widget (placed before arrow)
                if (widget.trailing != null) widget.trailing!,

                const SizedBox(width: 10),

                //? arrow icon
                Icon(
                  isExpanded ? Icons.keyboard_arrow_down : Icons.chevron_right,
                  size: 28,
                ),
              ],
            ),
          ),
        ),

        //? show the content if expanded
        if (isExpanded)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: widget.child,
          ),

        const MyDivider(),
      ],
    );
  }
}
