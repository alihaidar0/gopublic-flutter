import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/l10n.dart';
import '../../../utils/utils.dart';
import '../categories_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).categories,
            style: Theme.of(context).primaryTextTheme.headline1,
          ),
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
              color: Theme.of(context).colorScheme.onPrimary,
              height: 25,
              width: 25,
            ),
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/homePage',
                (Route<dynamic> route) => false,
              );
            },
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(
                height: 1,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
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
                  padding: const EdgeInsets.only(top: 15, bottom: 20),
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
                      width: 110,
                      onTap: () {
                        Navigator.of(context).pushNamed('/outdoorWizardScreen');
                      },
                      category: S.of(context).outdoorAds,
                      image: 'assets/icons/categories/outdoor.svg',
                    ),
                    CategoryWidget(
                      width: 110,
                      onTap: () {
                        Navigator.of(context).pushNamed('/indoorWizardScreen');
                      },
                      category: S.of(context).indoorAds,
                      image: 'assets/icons/categories/indoor.svg',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: 110,
                      onTap: () {},
                      category: S.of(context).sms,
                      image: 'assets/icons/categories/sms.svg',
                    ),
                    CategoryWidget(
                      width: 110,
                      onTap: () {
                        Navigator.of(context).pushNamed('/radioWizardScreen');
                      },
                      category: S.of(context).radioAds,
                      image: 'assets/icons/categories/radio.svg',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: 110,
                      onTap: () {
                        Navigator.of(context).pushNamed('/tvWizardScreen');
                      },
                      category: S.of(context).tvAds,
                      image: 'assets/icons/categories/tv.svg',
                    ),
                    CategoryWidget(
                      width: 110,
                      onTap: () {},
                      category: S.of(context).innovativeDesigns,
                      image: 'assets/icons/categories/new.svg',
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CategoryWidget(
                      width: 110,
                      onTap: () {},
                      category: S.of(context).socialMedia,
                      image: 'assets/icons/categories/media.svg',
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
