import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../src.dart';

class DialogWidget extends StatelessWidget {
  final VoidCallback? onPressedFirstButton;
  final VoidCallback? onPressedSecondButton;

  const DialogWidget({
    Key? key,
    this.onPressedFirstButton,
    this.onPressedSecondButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return Dialog(
      insetPadding: EdgeInsets.zero,
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          Container(
            height: deviceData.screenHeight,
            width: deviceData.screenWidth,
            color: Colors.white.withOpacity(0.5),
            child: GestureDetector(onTap: () {
              Navigator.of(context).pop();
            }),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10.0)),
              border: Border.all(color: Theme.of(context).hoverColor),
              color: Theme.of(context).canvasColor,
            ),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
            margin: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 120,
                ),
                Text(
                  S.of(context).theRequestHasBeenSuccessfullyInstalled,
                  style: Theme.of(context).primaryTextTheme.headline1,
                  textAlign: TextAlign.center,
                ),
                Text(
                  'يرجى تسديد دفعة 50% خلال 24 ساعة ليتم حجز  كافة تفاصيل الحملة',
                  style: Theme.of(context).textTheme.headline4,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(
                      onPressed: (){Navigator.of(context).pop();},
                      text: S.of(context).backToMain,
                    ),
                    SubmitButton(
                      onPressed: (){Navigator.of(context).pop();},
                      text: S.of(context).anotherRequest,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
