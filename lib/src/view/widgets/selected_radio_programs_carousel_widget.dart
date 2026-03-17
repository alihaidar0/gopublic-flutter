import 'package:flutter/material.dart';

import 'widgets.dart';

class SelectedRadioProgramsCarouselWidget extends StatelessWidget {
  final List<String> labels;
  final Function(String) onPressed;

  const SelectedRadioProgramsCarouselWidget({
    Key? key,
    required this.labels,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        itemCount: labels.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(width: index == 0 ? 5 : 0),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: SelectedRadioProgramsCarouselItemWidget(
                  label: labels.elementAt(index),
                  size: 62,
                  onTap: (String adId) {
                    onPressed(adId);
                  },
                ),
              ),
              index + 1 == labels.length
                  ? Container(
                      height: 62,
                      width: 62,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(62 / 2)),
                        border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),
                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                      ),
                      child: Center(
                        child: Text(
                          'أضف',
                          style: Theme.of(context).textTheme.headline3?.merge(
                            TextStyle(
                              color: Theme.of(context).colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          );
        },
      ),
    );
  }
}
