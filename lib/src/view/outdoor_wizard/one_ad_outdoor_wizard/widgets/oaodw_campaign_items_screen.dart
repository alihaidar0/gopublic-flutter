import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/device_config.dart';
import '../../../widgets/available_ads_widget.dart';
import '../../../widgets/item_filter_widget.dart';
import '../../../widgets/selected_ads_carousel_widget.dart';
import '../../../widgets/stepper_widget.dart';
import '../../../widgets/submit_button.dart';

class OAODWCampaignItemsScreen extends StatelessWidget {
  const OAODWCampaignItemsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> ads = [
      "assets/img/wizard/1.png",
      "assets/img/wizard/2.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/2.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/2.png",
      "assets/img/wizard/1.png",
      "assets/img/wizard/2.png",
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
      "سيارة متنقلة",
      "شاشة الكترونية",
      "سيارة متنقلة",
      "شاشة الكترونية",
      "سيارة متنقلة",
      "شاشة الكترونية",
      "سيارة متنقلة",
      "شاشة الكترونية",
    ];
    final List<String> describes = [
      "سيارة فان متنقلة مفتوحة من 4 جهات",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "سيارة فان متنقلة مفتوحة من 4 جهات",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "سيارة فان متنقلة مفتوحة من 4 جهات",
      "شاشة الكترونية ليد شاشة الكترونية ليد",
      "سيارة فان متنقلة مفتوحة من 4 جهات",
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
                            totalNum: 4,
                            currentNum: 4,
                            names: [
                              S.of(context).campaignType,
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).availableAds + ':',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline1,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                child: InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      enableDrag: true,
                                      backgroundColor: Colors.transparent,
                                      barrierColor:
                                          Theme.of(context).colorScheme.surface,
                                      builder: (context) => buildSheet(
                                        context,
                                        deviceData.screenHeight,
                                        deviceData.screenWidth,
                                        Theme.of(context)
                                            .colorScheme
                                            .onBackground,
                                        'دمشق',
                                      ),
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        S.of(context).filter,
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .headline5,
                                      ),
                                      Icon(
                                        Icons.filter_alt_sharp,
                                        size: 20,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                    ],
                                  ),
                                ),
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
                              onTap: (string) {},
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
                    Navigator.of(context).pushNamed('/oaodwReviewScreen');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSheet(
      context, double height, double width, Color color, String province) {
    final List<String> type = [
      'لوحات',
      'شاشات الكترونية',
      'سيارات',
      'مواقف باص',
      'أسطح',
      'جدران',
    ];
    return SizedBox(
      height: height * 0.8,
      child: Column(
        children: [
          Container(
            width: width * 0.3,
            height: 5,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(2)),
              color: color,
            ),
          ),
          const SizedBox(height: 3),
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              color: color,
            ),
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  S.of(context).theFilter,
                  style: Theme.of(context).primaryTextTheme.headline1,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/img/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 70.0),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.of(context).byType + ': ',
                                style: Theme.of(context).textTheme.headline1,
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Center(
                                  child: Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    spacing: 10.0,
                                    children: List<Widget>.generate(type.length,
                                        (int index) {
                                      return ItemFilterWidget(
                                        text: type[index],
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .headline5!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                        pressed: index == 1 ||
                                                index == 3 ||
                                                index == 4
                                            ? true
                                            : false,
                                        onTap: () {},
                                      );
                                    }),
                                  ),
                                ),
                              ),
                              const Divider(
                                height: 30,
                                color: Colors.white,
                                thickness: 0.8,
                              ),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.of(context).byRegion + ': ',
                                style: Theme.of(context).textTheme.headline1,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 14),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'ريفدمشق' ': ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline4,
                                      ),
                                      InkWell(
                                        child: Text(
                                          'تحديد الكل',
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1
                                              ?.merge(
                                                const TextStyle(
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                        ),
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    spacing: 10.0,
                                    children:
                                        List<Widget>.generate(6, (int index) {
                                      return ItemFilterWidget(
                                        text: 'صحنايا',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .subtitle1!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                        pressed: index == 1 ? true : false,
                                        onTap: () {},
                                      );
                                    }),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 14),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'ريفدمشق' ': ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline4,
                                      ),
                                      InkWell(
                                        child: Text(
                                          'تحديد الكل',
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1
                                              ?.merge(
                                                const TextStyle(
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                        ),
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    spacing: 10.0,
                                    children:
                                        List<Widget>.generate(6, (int index) {
                                      return ItemFilterWidget(
                                        text: 'صحنايا',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .subtitle1!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                        pressed: index == 1 ? true : false,
                                        onTap: () {},
                                      );
                                    }),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 14),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'ريفدمشق' ': ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline4,
                                      ),
                                      InkWell(
                                        child: Text(
                                          'تحديد الكل',
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1
                                              ?.merge(
                                                const TextStyle(
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                        ),
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    spacing: 10.0,
                                    children:
                                        List<Widget>.generate(6, (int index) {
                                      return ItemFilterWidget(
                                        text: 'صحنايا',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .subtitle1!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                        pressed: index == 1 ? true : false,
                                        onTap: () {},
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: color,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SubmitButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            text: S.of(context).complete,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
