import 'package:flutter/material.dart';

class ItemFilterWidget extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final bool pressed;
  final VoidCallback onTap;

  const ItemFilterWidget({
    Key? key,
    required this.text,
    required this.textStyle,
    required this.pressed,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
        color: pressed
            ? Theme.of(context).colorScheme.primary
            : Colors.transparent,
      ),
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 16),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: textStyle,
        ),
      ),
    );
  }
}
