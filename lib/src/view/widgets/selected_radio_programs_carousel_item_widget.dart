import 'package:flutter/material.dart';

class SelectedRadioProgramsCarouselItemWidget extends StatelessWidget {
  final String label;
  final double size;
  final Function(String) onTap;

  const SelectedRadioProgramsCarouselItemWidget({
    Key? key,
    required this.label,
    required this.size,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: <Widget>[
          Container(
            height: size,
            width: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(size / 2)),
              border: Border.all(color: Theme.of(context).hoverColor),
              color: Theme.of(context).colorScheme.onBackground,
            ),
            child: Center(
              child: Text(
                label,
                style: Theme.of(context).primaryTextTheme.headline4,
              ),
            ),
          ),
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              color: Theme.of(context).colorScheme.primary,
            ),
            child: IconButton(
              icon: Icon(
                Icons.close,
                size: 20,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              padding: EdgeInsets.zero,
              onPressed: () {
                onTap(label);
              },
            ),
          ),
        ],
      ),
    );
  }
}
