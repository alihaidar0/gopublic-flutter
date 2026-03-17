import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/utils.dart';

class RadioOrderRecordingWidget extends StatelessWidget {
  const RadioOrderRecordingWidget({Key? key}) : super(key: key);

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
                  S.of(context).adRecording,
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
              S.of(context).recordingType + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              'سرد',
              style: Theme.of(context).textTheme.headline4,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).numberOfBroadcasters + ": ",
              style: Theme.of(context).primaryTextTheme.headline4,
            ),
            Text(
              '2',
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
