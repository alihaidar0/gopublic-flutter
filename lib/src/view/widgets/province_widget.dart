import 'package:flutter/material.dart';

class ProvinceWidget extends StatelessWidget {
  final String province;
  final bool pressed;

  const ProvinceWidget({
    Key? key,
    required this.province,
    required this.pressed,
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
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 35),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Text(
        province,
        style: Theme.of(context).textTheme.headline5,
      ),
    );
  }
}
