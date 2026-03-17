import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoryWidget extends StatelessWidget {
  final String category;
  final String image;
  final double width;
  final Function() onTap;

  const CategoryWidget({
    Key? key,
    required this.category,
    required this.onTap,
    required this.image,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Theme.of(context).colorScheme.secondary,
      highlightColor: Colors.transparent,
      onTap: () {
        onTap();
      },
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              width: width,
              height: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(width / 2)),
                border: Border.all(
                  color: Theme.of(context).colorScheme.secondary,
                ),
                color: Theme.of(context).colorScheme.onBackground,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(width / 2),
                child: Center(
                  child: SvgPicture.asset(
                    image,
                  ),
                ),
              ),
            ),
            Text(
              category,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).primaryTextTheme.headline1,
            ),
          ],
        ),
      ),
    );
  }
}
