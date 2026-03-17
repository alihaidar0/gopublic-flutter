import 'package:flutter/material.dart';

import 'widgets.dart';

class SelectedAdsCarouselWidget extends StatelessWidget {
  final List<String> images;
  final List<String> labels;
  final Function(String) onPressed;

  const SelectedAdsCarouselWidget({
    Key? key,
    required this.images,
    required this.labels,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        itemCount: images.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(width: index == 0 ? 5 : 0),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: SelectedAdsCarouselItemWidget(
                  image: images.elementAt(index),
                  label: labels.elementAt(index),
                  size: 70,
                  onTap: (String adId) {
                    onPressed(adId);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
