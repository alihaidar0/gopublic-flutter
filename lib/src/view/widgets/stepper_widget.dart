import 'package:flutter/material.dart';

class StepperWidget extends StatelessWidget {
  final int totalNum;
  final int currentNum;
  final List<String> names;
  final double width;

  const StepperWidget({
    Key? key,
    required this.totalNum,
    required this.currentNum,
    required this.names,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 60,
      child: Column(
        children: [
          Row(
            textDirection: TextDirection.ltr,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List<Widget>.generate(
              totalNum,
              (index) {
                return Row(
                  children: [
                    index < totalNum - 1
                        ? Container(
                            height: 4,
                            width: (width - 24 - ((totalNum - 1) * 15)) /
                                (totalNum - 1),
                            color: index > currentNum - 2
                                ? Colors.white
                                : Theme.of(context).hoverColor,
                          )
                        : const SizedBox(height: 0, width: 0),
                    ImageIcon(
                      AssetImage(
                        index < currentNum - 1
                            ? 'assets/icons/before_active_step.png'
                            : index == currentNum - 1
                                ? 'assets/icons/active_step.png'
                                : 'assets/icons/after_active_step.png',
                      ),
                      size: index == currentNum - 1 ? 24 : 15,
                      color: index > currentNum - 1
                          ? Colors.white
                          : Theme.of(context).hoverColor,
                    ),
                  ],
                );
              },
            ),
          ),
          Row(
            textDirection: TextDirection.ltr,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List<Widget>.generate(
              totalNum,
              (index) {
                return SizedBox(
                  width: width / (totalNum + 1),
                  child: Text(
                    names[index],
                    textAlign: index == 0
                        ? TextAlign.end
                        : index == totalNum - 1
                            ? TextAlign.start
                            : TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
