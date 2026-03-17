import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';

class RWNarrationsDatesAndQuantitiesScreen extends StatelessWidget {
  const RWNarrationsDatesAndQuantitiesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      "نشرة 1",
      "نشرة 2",
    ];
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).narrations,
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
                    Container(
                      color: Colors.grey.withOpacity(0.5),
                      child: SelectedRadioProgramsCarouselWidget(
                        labels: labels,
                        onPressed: (String ad) {},
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    S.of(context).campaignDate + ':',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .headline3,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  DatePickerWidget(
                                    deliveryDay: DateTime.now(),
                                    label: S.of(context).campaignStart,
                                    size: 160,
                                    onChanged: (deliveryDay) {},
                                  ),
                                  DatePickerWidget(
                                    deliveryDay: DateTime.now(),
                                    label: S.of(context).campaignEnd,
                                    size: 160,
                                    onChanged: (deliveryDay) {},
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    S.of(context).chooseCampaignShowTimes + ':',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .headline3,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Stack(
                                    alignment: AlignmentDirectional.center,
                                    children: [
                                      SizedBox(
                                        height: deviceData.screenWidth * 0.28,
                                        width: deviceData.screenWidth * 0.28,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              deviceData.screenWidth * 0.28 / 2),
                                          child: Image.asset(
                                            'assets/img/narrations/time.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: deviceData.screenWidth * 0.28,
                                        width: deviceData.screenWidth * 0.28,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(
                                                    deviceData.screenWidth *
                                                        0.28 /
                                                        2)),
                                            border: Border.all(
                                                color: Theme.of(context).hoverColor,
                                                width: 3),
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onBackground
                                                .withOpacity(0.5)),
                                        child: Center(
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                S.of(context).normalTimes,
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .subtitle1
                                                    ?.merge(
                                                  TextStyle(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .secondary,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 10),
                                              const Icon(
                                                Icons.check,
                                                size: 50,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Stack(
                                    alignment: AlignmentDirectional.center,
                                    children: [
                                      SizedBox(
                                        height: deviceData.screenWidth * 0.28,
                                        width: deviceData.screenWidth * 0.28,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              deviceData.screenWidth * 0.28 / 2),
                                          child: Image.asset(
                                            'assets/img/narrations/time.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 5, right: 5, bottom: 50.0),
                                        child: Text(
                                          S.of(context).rushHours,
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1
                                              ?.merge(
                                            TextStyle(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimaryContainer,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Stack(
                                    alignment: AlignmentDirectional.center,
                                    children: [
                                      SizedBox(
                                        height: deviceData.screenWidth * 0.28,
                                        width: deviceData.screenWidth * 0.28,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              deviceData.screenWidth * 0.28 / 2),
                                          child: Image.asset(
                                            'assets/img/narrations/time.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 5, right: 5, bottom: 50.0),
                                        child: Text(
                                          S.of(context).advertisingPeakTimes,
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1
                                              ?.merge(
                                            TextStyle(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimaryContainer,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Wrap(
                                alignment: WrapAlignment.start,
                                crossAxisAlignment: WrapCrossAlignment.start,
                                spacing: 6.0,
                                children: List<Widget>.generate(12, (int index) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primaryContainer),
                                      color: index == 2 || index == 4
                                          ? Theme.of(context).colorScheme.primary
                                          : Colors.transparent,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 16),
                                    margin: const EdgeInsets.symmetric(vertical: 3),
                                    child: Text(
                                      '10:00',
                                      style: Theme.of(context).textTheme.subtitle2,
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    S.of(context).newscastDuration + ':',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .headline3,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        'المدة(ثواني)',
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .headline5,
                                      ),
                                      const SizedBox(height: 10),
                                      Container(
                                        width: 120,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(5)),
                                          border: Border.all(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .secondary,
                                            width: 0.2,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: <Widget>[
                                            IconButton(
                                              icon: Icon(
                                                Icons.add_circle_outline_sharp,
                                                size: 20,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                              ),
                                              padding: EdgeInsets.zero,
                                              onPressed: () {},
                                            ),
                                            Center(
                                              child: Text(
                                                '5',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headline4,
                                              ),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                Icons.remove_circle_outline_sharp,
                                                size: 20,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                              ),
                                              padding: EdgeInsets.zero,
                                              onPressed: () {},
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        S.of(context).thePrice,
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .headline5,
                                      ),
                                      const SizedBox(height: 10),
                                      Helper.getPrice(
                                        3000,
                                        context,
                                        style:
                                        Theme.of(context).textTheme.headline5,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '(كل 5 ثانية بعد ال60 ثانية لها سعر متغير)',
                                    style:
                                    Theme.of(context).primaryTextTheme.subtitle2,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).notes + ':',
                                style: Theme.of(context).primaryTextTheme.headline3,
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 5 * 24.0,
                                child: TextField(
                                  style: Theme.of(context).textTheme.headline4,
                                  keyboardType: TextInputType.text,
                                  maxLines: 5,
                                  decoration: InputDecoration(
                                    hintText: "أدخل النص هنا...",
                                    filled: true,
                                    helperStyle:
                                    Theme.of(context).textTheme.headline6?.merge(
                                      TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimaryContainer,
                                      ),
                                    ),
                                  ),
                                  onChanged: (value) {},
                                  textInputAction: TextInputAction.next,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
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
