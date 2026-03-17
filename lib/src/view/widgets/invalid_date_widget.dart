import 'package:flutter/material.dart';

import '../../../generated/l10n.dart';
import 'widgets.dart';

class InvalidDateWidgets extends StatelessWidget {
  final DateTime invalidDate;
  final List<DateTime> dates;
  final List<String> areas;
  final int chosen;
  final Function(int) onPressed;

  const InvalidDateWidgets({
    Key? key,
    required this.invalidDate,
    required this.dates,
    required this.areas,
    required this.chosen,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DateAreaWidget(
          date: invalidDate,
          area: S.of(context).theSpecifiedDateIsNotAvailable,
          active: false,
          pressed: false,
        ),
        Text(
          S
              .of(context)
              .youCanChooseTheCampaignStartDateFromTheFollowingAvailableDates,
          style: Theme.of(context).textTheme.headline3,
        ),
        const SizedBox(height: 10),
        Column(
          children: List<Widget>.generate(
            dates.length,
            (int index) {
              return MaterialButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  onPressed(index + 1);
                },
                child: DateAreaWidget(
                  date: invalidDate,
                  area: areas[index],
                  active: true,
                  pressed: chosen == index + 1 ? true : false,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
