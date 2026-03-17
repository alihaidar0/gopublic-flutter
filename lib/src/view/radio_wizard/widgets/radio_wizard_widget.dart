import 'package:flutter/material.dart';

class RadioWizardWidget extends StatelessWidget {
  final String category;
  final String image;
  final double size;
  final Function() onTap;

  const RadioWizardWidget({
    Key? key,
    required this.category,
    required this.onTap,
    required this.image,
    required this.size,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Theme.of(context).colorScheme.secondary,
      highlightColor: Colors.transparent,
      onTap: () {
        onTap();
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(size / 2)),
          border: Border.all(
            color: Theme.of(context).colorScheme.secondary,
            width: 4,
          ),
          color: Theme.of(context).colorScheme.onBackground,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(size / 2),
          child: Stack(
            alignment: AlignmentDirectional.bottomCenter,
            children: [
              Center(
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  height: size,
                ),
              ),
              Container(
                height: size / 4,
                width: size,
                color: Colors.black38,
                child: Center(
                  child: Text(
                    category,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).primaryTextTheme.headline5,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
