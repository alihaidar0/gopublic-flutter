import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/device_config.dart';
import 'categories_carousel_widget.dart';
import 'home_banner_Slider_widget.dart';
import 'offers_carousel_widget.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> slides = [
      "assets/img/main-screen/slide1.png",
    ];
    final List<String> categories = [
      "assets/img/main-screen/slide1.png",
      "assets/img/main-screen/cat2.png",
      "assets/img/main-screen/cat3.png",
      "assets/img/main-screen/cat4.png",
      "assets/img/main-screen/cat5.png",
      "assets/img/main-screen/cat6.png",
    ];
    final List<String> offers = [
      "assets/img/main-screen/offer1.png",
      "assets/img/main-screen/offer1.png",
      "assets/img/main-screen/offer1.png",
    ];
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          height: deviceData.screenHeight,
          width: deviceData.screenWidth,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/img/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(top: 5, bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                HomeBannerSliderWidget(
                  slides: slides,
                ),
                ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  title: Text(
                    S.of(context).categories,
                    style: Theme.of(context).primaryTextTheme.headline3,
                  ),
                ),
                CategoriesCarouselWidget(
                  categories: categories,
                  onPressed: (String category) {
                    Navigator.of(context).pushNamed('/categoriesScreen');
                  },
                ),
                ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  title: Text(
                    S.of(context).offers,
                    style: Theme.of(context).primaryTextTheme.headline3,
                  ),
                ),
                OffersCarouselWidget(
                  offers: offers,
                  onPressed: (String offer) {
                    Navigator.of(context).pushNamed('/offersScreen');
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
