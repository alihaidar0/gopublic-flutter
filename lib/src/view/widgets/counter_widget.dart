import 'package:flutter/material.dart';

class CounterWidget extends StatelessWidget {
  final VoidCallback increment;
  final VoidCallback decrement;
  final int duration;
  final double width;

  const CounterWidget({
    Key? key,
    required this.increment,
    required this.decrement,
    required this.duration,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          IconButton(
            icon: Icon(
              Icons.add_circle_outline_sharp,
              size: 25,
              color: Theme.of(context).colorScheme.primary,
            ),
            padding: EdgeInsets.zero,
            onPressed: increment,
          ),
          Center(
            child: Text(
              duration.toString(),
              style: Theme.of(context).textTheme.headline4,
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.remove_circle_outline_sharp,
              size: 25,
              color: Theme.of(context).colorScheme.primary,
            ),
            padding: EdgeInsets.zero,
            onPressed: decrement,
          ),
        ],
      ),
    );
  }
}
