import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../utils/utils.dart';
import '../../widgets/widgets.dart';

class IDWCampaignItemsScreen extends StatelessWidget {
  const IDWCampaignItemsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> ads = [
      "assets/img/wizard/3.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/3.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/3.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/3.png",
      "assets/img/wizard/1.png",
    ];
    final List<String> labels = [
      "جرمانا",
      "جرمانا",
      "جرمانا",
      "جرمانا",
      "جرمانا",
      "جرمانا",
      "جرمانا",
      "جرمانا",
    ];
    final List<String> titles = [
      "عربة تسوق",
      "شاشة الكترونية",
      "عربة تسوق",
      "شاشة الكترونية",
      "عربة تسوقة",
      "شاشة الكترونية",
      "عربة تسوق",
      "شاشة الكترونية",
    ];
    final List<String> describes = [
      "عربة تسوق",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "عربة تسوق",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "عربة تسوق",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "عربة تسوق",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
    ];
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).outdoorAds,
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
          child: Stack(
            alignment: AlignmentDirectional.topCenter,
            children: [
              SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 10, bottom: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: StepperWidget(
                            totalNum: 3,
                            currentNum: 3,
                            names: [
                              S.of(context).campaignStartDate,
                              S.of(context).campaignLocations,
                              S.of(context).ads,
                            ],
                            width: deviceData.screenWidth - 40,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          color: Colors.grey.withOpacity(0.5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    S.of(context).theNumber + ': 6',
                                    style:
                                        Theme.of(context).textTheme.headline6,
                                  ),
                                  const SizedBox(width: 25)
                                ],
                              ),
                              SelectedAdsCarouselWidget(
                                images: ads,
                                labels: labels,
                                onPressed: (String ad) {},
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).ads + ':',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline1,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children:
                              List<Widget>.generate(ads.length, (int index) {
                            return AvailableAdsWidget(
                              width: deviceData.screenWidth * 0.42,
                              margin: deviceData.screenWidth * 0.03,
                              image: ads[index],
                              label: labels[index],
                              title: titles[index],
                              describe: describes[index],
                              price: 300,
                              onPlusPressed: () {},
                              onTap: () {},
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: GestureDetector(
                  child: Container(
                    width: deviceData.screenWidth,
                    height: 45,
                    color: Theme.of(context).hoverColor,
                    child: Center(
                      child: Text(
                        S.of(context).next,
                        style: Theme.of(context).primaryTextTheme.headline3,
                      ),
                    ),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => DialogWidget(
                        title: S.of(context).successfullyAddedToCart,
                        textFirstButton: S.of(context).cartReview,
                        textSecondButton: S.of(context).anotherRequest,
                      ),
                    ).then((value) {
                      if (value == 'firstButton') {
                        Navigator.of(context).pushNamed('/homePage');
                      }
                      if (value == 'secondButton') {
                        Navigator.of(context).pushNamed('/categoriesScreen');
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
