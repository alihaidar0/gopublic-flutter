import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../generated/l10n.dart';

class Helper {
  late final BuildContext context;
  late final DateTime currentBackPressTime;

  Helper.of(
    BuildContext _context,
  ) {
    context = _context;
  }

  static Widget getPrice(
    double myPrice,
    BuildContext context, {
    String zeroPlaceholder = '-',
    TextStyle? style,
  }) {
    try {
      if (myPrice == 0) {
        return Text(
          '-',
          style: Theme.of(context).textTheme.headline5?.merge(
                TextStyle(
                  color: Theme.of(context).hoverColor,
                ),
              ),
        );
      }
      return RichText(
        softWrap: false,
        overflow: TextOverflow.fade,
        maxLines: 1,
        text: TextSpan(
          text: myPrice.toStringAsFixed(2),
          style: style ??
              Theme.of(context).textTheme.headline5?.merge(
                    TextStyle(
                      color: Theme.of(context).hoverColor,
                    ),
                  ),
          children: <TextSpan>[
            TextSpan(
              text: ' ل.س ',
              style: style ??
                  Theme.of(context).textTheme.headline5?.merge(
                        TextStyle(color: Theme.of(context).hoverColor),
                      ),
            ),
          ],
        ),
      );
    } catch (e) {
      return const Text('');
    }
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (now.difference(currentBackPressTime) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(msg: S.of(context).tapAgainToLeave);
      return Future.value(false);
    }
    SystemChannels.platform.invokeMethod('SystemNavigator.pop');
    return Future.value(true);
  }
}
