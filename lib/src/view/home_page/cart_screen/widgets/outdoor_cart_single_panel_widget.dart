import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class OutdoorCartSinglePanelWidget extends StatelessWidget {
  const OutdoorCartSinglePanelWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(
                  S.of(context).typeOfService + ": ",
                  style: Theme.of(context).primaryTextTheme.headline4,
                ),
                Text(
                  S.of(context).singlePanel,
                  style: Theme.of(context).primaryTextTheme.headline4?.merge(
                        TextStyle(
                          color: Theme.of(context).hoverColor,
                        ),
                      ),
                ),
              ],
            ),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              iconSize: 25,
              onPressed: () {},
              icon: const Icon(
                Icons.delete,
              ),
            )
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).describe + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              'لوحة 6X3',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).startDate + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              DateFormat('hh:mm:ss').format(DateTime.now()),
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).campaignDuration + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              "14 يوم",
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).place + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              'ريف دمشق- جرمانا',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).notes + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Expanded(
              child: Text(
                ' أرجو اعلامي بالترتيبات اللازمة للمقابلة مع العلم اني'
                'متاح في أيام العطل للتواصل',
                style: Theme.of(context).textTheme.headline4,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).servicePrice + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Helper.getPrice(300, context),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).printPrice + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Helper.getPrice(500, context),
          ],
        ),
      ],
    );
  }
}
