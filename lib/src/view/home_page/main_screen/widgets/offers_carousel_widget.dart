import 'package:flutter/material.dart';

import '../main_screen.dart';

class OffersCarouselWidget extends StatelessWidget {
  final List<String> offers;
  final Function(String) onPressed;

  const OffersCarouselWidget(
      {Key? key, required this.offers, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        itemCount: offers.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(width: index == 0 ? 10 : 0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                width: 220,
                child: OffersCarouselItemWidget(
                  category: offers.elementAt(index),
                  onTap: (String categoryId) {
                    onPressed(categoryId);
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
