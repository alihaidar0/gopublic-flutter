import 'package:flutter/material.dart';

import '../../utils/utils.dart';

class AvailableAdsWidget extends StatelessWidget {
  final double width;
  final double margin;
  final String image;
  final String label;
  final double price;
  final String title;
  final String describe;
  final VoidCallback onTap;
  final VoidCallback onPlusPressed;

  const AvailableAdsWidget({
    Key? key,
    required this.width,
    required this.margin,
    required this.image,
    required this.label,
    required this.price,
    required this.title,
    required this.describe,
    required this.onTap,
    required this.onPlusPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        margin: EdgeInsets.all(margin),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onBackground,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          border:
              Border.all(color: Theme.of(context).colorScheme.primaryContainer),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Stack(
                alignment: AlignmentDirectional.topEnd,
                children: [
                  Image.asset(
                    image,
                    fit: BoxFit.cover,
                    height: width * 0.85,
                    width: width,
                  ),
                  Container(
                    padding: const EdgeInsets.all(3),
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(3)),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: Text(
                      label,
                      style: Theme.of(context).primaryTextTheme.caption,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).primaryTextTheme.bodyText1,
                        ),
                        Helper.getPrice(
                          price,
                          context,
                          style: Theme.of(context).textTheme.subtitle2?.merge(
                                TextStyle(
                                  color: Theme.of(context).hoverColor,
                                ),
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: width * 0.5,
                          child: Text(
                            describe,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: Theme.of(context).textTheme.subtitle2,
                          ),
                        ),
                        SizedBox(
                          height: 25,
                          width: 25,
                          child: IconButton(
                            icon: Icon(
                              Icons.add_circle_outline_sharp,
                              size: 25,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: onPlusPressed,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
