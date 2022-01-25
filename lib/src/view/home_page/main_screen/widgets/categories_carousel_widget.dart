import 'package:flutter/material.dart';
import '../main_screen.dart';

class CategoriesCarouselWidget extends StatelessWidget {
  final List<String> categories;
  final Function(String) onPressed;

  const CategoriesCarouselWidget(
      {Key? key, required this.categories, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
            height: 140,
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: ListView.builder(
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    SizedBox(width: index == 0 ? 10 : 0),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      width: 100,
                      child: CategoriesCarouselItemWidget(
                        category: categories.elementAt(index),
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
