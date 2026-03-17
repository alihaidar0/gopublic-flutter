import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';

class RWQuickNewsProgramWidget extends StatelessWidget {
  final String radioName;
  final String radioImage;
  final double width;
  final VoidCallback onTapDemand;
  final VoidCallback onTapReview;

  const RWQuickNewsProgramWidget({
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
      height: width * 0.4,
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
              fit: BoxFit.fill,
              height: width * 0.4,
              width: width * 0.25,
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
                  Row(
                    children: [
                      Text(
                        'المقدمين:',
                        style: Theme.of(context).primaryTextTheme.headline5,
                      ),
                      Text(
                        'باسل محرز',
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'نوع البرنامج:',
                        style: Theme.of(context).primaryTextTheme.headline5,
                      ),
                      Text(
                        'اجتماعي',
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Wrap(
                          alignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          spacing:5,
                          children: List<Widget>.generate(8, (index) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.secondary,
                                  width: 0.5,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 3),
                              margin: const EdgeInsets.symmetric(
                                  vertical: 3),
                              child: Column(
                                children: [
                                  Text(
                                    'السبت',
                                    style: Theme.of(context).textTheme.subtitle2,
                                  ),
                                  Text(
                                    '09:00',
                                    style: Theme.of(context).textTheme.subtitle2,
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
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
                              'طلب مقابلة',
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
