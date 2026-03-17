import 'package:flutter/material.dart';

import '../../utils/utils.dart';
import 'widgets.dart';

class DialogWidget extends StatelessWidget {
  final String? title;
  final String? subTitle;
  final String textFirstButton;
  final String textSecondButton;

  const DialogWidget({
    Key? key,
    this.title,
    this.subTitle,
    required this.textFirstButton,
    required this.textSecondButton,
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
                  title != null ? title.toString() : '',
                  style: Theme.of(context).primaryTextTheme.headline1,
                  textAlign: TextAlign.center,
                ),
                Text(
                  subTitle != null ? subTitle.toString() : '',
                  style: Theme.of(context).textTheme.headline4,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(
                      onPressed: () {
                        Navigator.of(context).pop('firstButton');
                      },
                      text: textFirstButton,
                    ),
                    SubmitButton(
                      onPressed: () {
                        Navigator.of(context).pop('secondButton');
                      },
                      text: textSecondButton,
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
