import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';

class OffersCarouselItemWidget extends StatelessWidget {
  final String category;
  final Function(String) onTap;

  const OffersCarouselItemWidget({
    Key? key,
    required this.category,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onPrimary,
        borderRadius: const BorderRadius.all(Radius.circular(15.0)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Image.asset(
              category,
              fit: BoxFit.cover,
              height: 140,
              width: 200,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'إعلانك علينا',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headline5?.merge(
                          const TextStyle(color: Colors.black),
                        ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 130,
                        child: Text(
                          "اعلان طرقي + راديو + رسائل",
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.subtitle2?.merge(
                                const TextStyle(color: Colors.black),
                              ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          onTap(category);
                        },
                        child: Text(
                          S.of(context).details,
                          style: Theme.of(context)
                              .primaryTextTheme
                              .headline5
                              ?.merge(
                                TextStyle(
                                  color: Theme.of(context).hoverColor,
                                ),
                              ),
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
    );
  }
}
