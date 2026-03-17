import 'package:flutter/material.dart';

class AreaWidget extends StatelessWidget {
  final String area;
  final VoidCallback pressed;

  const AreaWidget({
    Key? key,
    required this.area,
    required this.pressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.primary),
      ),
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            area,
            style: Theme.of(context).textTheme.headline5,
          ),
          SizedBox(
            height: 15,
            width: 25,
            child: IconButton(
              icon: Icon(
                Icons.close,
                size: 15,
                color: Theme.of(context).colorScheme.primary,
              ),
              padding: EdgeInsets.zero,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
