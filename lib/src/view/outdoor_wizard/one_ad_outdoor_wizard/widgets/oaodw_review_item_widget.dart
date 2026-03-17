import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class OAODWReviewItemWidget extends StatelessWidget {
  const OAODWReviewItemWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Table(
          columnWidths: const {1: FractionColumnWidth(0.7)},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).typeOfService + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).singlePanel,
                    style: Theme.of(context).textTheme.headline5?.merge(
                          TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).describe + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).panel + "  6X3",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).startDate + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    DateFormat('yyyy/MM/dd').format(DateTime.now()),
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).campaignDuration + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    '14 يوم',
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).place + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    'ريف دمشق - جرمانا',
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).notes + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    'أرجو اعلامي بالترتيبات اللازمة للنشرة مع العلم اني متاح في أيام العطل للتواصل',
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).servicePrice + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Helper.getPrice(300, context),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    S.of(context).printPrice + ":",
                    style: Theme.of(context).textTheme.headline5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Helper.getPrice(50, context),
                ),
              ],
            ),
          ],
        ),
        const Divider(
          height: 8,
          thickness: 0.1,
          color: Colors.white,
        )
      ],
    );
  }
}
