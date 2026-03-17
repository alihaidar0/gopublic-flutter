import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/utils.dart';

class RadioOrderSponsorWidget extends StatelessWidget {
  const RadioOrderSponsorWidget({Key? key}) : super(key: key);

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
                  S.of(context).sponsoringAParagraph,
                  style: Theme.of(context).primaryTextTheme.headline4?.merge(
                        TextStyle(
                          color: Theme.of(context).hoverColor,
                        ),
                      ),
                ),
              ],
            ),
            Helper.getPrice(300, context),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).radioName + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              'المدينة اف ام',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).paragraphName + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              'المختار',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).sponsorDate + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              DateFormat('yyyy/MM/dd').format(DateTime.now()),
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).sponsorDuration + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              "15 دقيقة",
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
                'أرجو اعلامي بالترتيبات اللازمة للمقابلة مع العلم اني '
                'متاح في أيام العطل للتواصل',
                style: Theme.of(context).textTheme.headline4,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
