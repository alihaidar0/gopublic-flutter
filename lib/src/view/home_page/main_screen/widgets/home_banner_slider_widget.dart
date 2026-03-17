import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../utils/utils.dart';

class HomeBannerSliderWidget extends StatelessWidget {
  final List<String> slides;

  const HomeBannerSliderWidget({Key? key, s, required this.slides})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return CarouselSlider(
      options: CarouselOptions(
        autoPlay: false,
        autoPlayInterval: const Duration(seconds: 7),
        height: 200,
        viewportFraction: 1.0,
        enlargeCenterPage: false,
      ),
      items: slides.map((String slide) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 5),
              width: deviceData.screenWidth * 0.9,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).focusColor.withOpacity(0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                child: Image.asset(
                  slide,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
