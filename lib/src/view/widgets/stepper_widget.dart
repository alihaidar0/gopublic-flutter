import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.primary,
                          )
                        : const SizedBox(height: 0, width: 0),
                    SvgPicture.asset(
                      index < currentNum - 1
                          ? 'assets/icons/stepper/after_active_step.svg'
                          : index == currentNum - 1
                              ? 'assets/icons/stepper/active_step.svg'
                              : 'assets/icons/stepper/before_active_step.svg',
                      height: index == currentNum - 1 ? 24 : 15,
                    )
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 5),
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
                    style: Theme.of(context).primaryTextTheme.subtitle2,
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
