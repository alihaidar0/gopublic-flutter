import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';
import '../../../src.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).categories),
          leading: IconButton(
            icon: Image.asset(
              'assets/icons/home.png',
              color: Colors.white,
              height: 30,
              width: 30,
            ),
            onPressed: () {
              Navigator.of(context).pushNamed('/homePage');
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 20),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.zero,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(height: 1, color: Colors.white),
            ),
          ),
        ),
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
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    S.of(context).chooseTheTypeOfAdvertisement + ':',
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {
                        Navigator.of(context).pushNamed('/outdoorWizardScreen');
                      },
                      category: S.of(context).outdoorAds,
                      image: 'assets/icons/road.png',
                    ),
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).indoorAds,
                      image: 'assets/icons/road.png',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).sms,
                      image: 'assets/icons/sms.png',
                    ),
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).radioAds,
                      image: 'assets/icons/radio.png',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).tvAds,
                      image: 'assets/icons/tv.png',
                    ),
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).innovativeDesigns,
                      image: 'assets/icons/new.png',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: deviceData.screenWidth * 0.25,
                      onTap: () {},
                      category: S.of(context).socialMedia,
                      image: 'assets/icons/media.png',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
