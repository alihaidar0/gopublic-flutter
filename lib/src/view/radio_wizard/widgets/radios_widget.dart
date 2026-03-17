import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../generated/l10n.dart';

class RadiosWidget extends StatelessWidget {
  final String radioName;
  final String radioImage;
  final double width;
  final VoidCallback onTapDemand;
  final VoidCallback onTapReview;

  const RadiosWidget({
    Key? key,
    required this.radioName,
    required this.radioImage,
    required this.width,
    required this.onTapDemand,
    required this.onTapReview,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: width * 0.3,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary,
          width: 1,
        ),
        color: Theme.of(context).colorScheme.onBackground,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.horizontal(right: Radius.circular(14)),
            child: Image.asset(
              radioImage,
              fit: BoxFit.cover,
              height: width * 0.3,
              width: width * 0.3,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        radioName,
                        style: Theme.of(context).primaryTextTheme.headline4,
                      ),
                      InkWell(
                        onTap: onTapReview,
                        child: Text(
                          S.of(context).review,
                          style: Theme.of(context).textTheme.subtitle2?.merge(
                                TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'أذاعة + تلفزيون',
                    style: Theme.of(context).textTheme.subtitle2,
                  ),
                  Text(
                    'التنردد: 88.7',
                    style: Theme.of(context).textTheme.subtitle2,
                  ),
                  Row(
                    children: [
                      Container(
                        height: 12,
                        width: 12,
                        padding: const EdgeInsets.all(1),
                        margin: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 0.5,
                          ),
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/radio/facebook.svg',
                        ),
                      ),
                      Container(
                        height: 12,
                        width: 12,
                        padding: const EdgeInsets.all(1),
                        margin: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 0.5,
                          ),
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/radio/instagram.svg',
                        ),
                      ),
                      Container(
                        height: 12,
                        width: 12,
                        padding: const EdgeInsets.all(1),
                        margin: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 0.5,
                          ),
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/radio/net.svg',
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 3),
                            child: Center(
                              child: Text(
                                'دمشق',
                                style: Theme.of(context).textTheme.subtitle2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 3),
                            child: Center(
                              child: Text(
                                'حمص',
                                style: Theme.of(context).textTheme.subtitle2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 3),
                            child: Center(
                              child: Text(
                                'حماه',
                                style: Theme.of(context).textTheme.subtitle2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 3),
                            child: Center(
                              child: Text(
                                'حلب',
                                style: Theme.of(context).textTheme.subtitle2,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 0.5,
                          ),
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 1, horizontal: 5),
                        child: InkWell(
                          onTap: onTapDemand,
                          child: Center(
                            child: Text(
                              'طلب',
                              style: Theme.of(context).textTheme.subtitle2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
