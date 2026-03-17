import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/utils.dart';

class SmsOrderPackageWidget extends StatelessWidget {
  const SmsOrderPackageWidget({Key? key}) : super(key: key);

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
                  S.of(context).messagePackage,
                  style: Theme.of(context).primaryTextTheme.headline4?.merge(
                        TextStyle(
                          color: Theme.of(context).hoverColor,
                        ),
                      ),
                ),
              ],
            ),
            Helper.getPrice(500, context),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).segment + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              '1000 - 2000',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).numberOfMessages + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              '1500',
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
      ],
    );
  }
}
