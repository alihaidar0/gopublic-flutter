import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';

class OutdoorStreamingScreen extends StatelessWidget {
  const OutdoorStreamingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      "نقل 1",
      "نقل 2",
    ];
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).outdoorStreaming,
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
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).serviceDate + ':',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline3,
                              ),
                              DatePickerWidget(
                                deliveryDay: DateTime.now(),
                                label: S.of(context).campaignEnd,
                                size: 160,
                                onChanged: (deliveryDay) {},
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
                                    'مدة النقل الخارجي:',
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
                                        height: deviceData.screenWidth * 0.3,
                                        width: deviceData.screenWidth * 0.3,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              deviceData.screenWidth * 0.15),
                                          child: Image.asset(
                                            'assets/img/narrations/time.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: deviceData.screenWidth * 0.3,
                                        width: deviceData.screenWidth * 0.3,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(
                                                    deviceData.screenWidth *
                                                        0.15)),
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
                                                "60",
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .headline2
                                                    ?.merge(
                                                  TextStyle(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .secondary,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                "دقيقة",
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .headline2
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
                                        height: deviceData.screenWidth * 0.3,
                                        width: deviceData.screenWidth * 0.3,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              deviceData.screenWidth * 0.15),
                                          child: Image.asset(
                                            'assets/img/narrations/time.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 5, right: 5, bottom: 50.0),
                                        child: Column(
                                          children: [
                                            Text(
                                              '30',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1
                                                  ?.merge(
                                                TextStyle(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onPrimaryContainer,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              'دقيقة',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1
                                                  ?.merge(
                                                TextStyle(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onPrimaryContainer,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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
                                    'مقدم النقل الخارجي:',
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
                                            'assets/img/outdoor-streaming/1.png',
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
                                                "مذيعين",
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .headline4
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
                                            'assets/img/outdoor-streaming/2.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 50, right: 5),
                                        child: Text(
                                          'مذيعة',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headline4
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
                                            'assets/img/outdoor-streaming/3.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 50, right: 5),
                                        child: Text(
                                          'مذيع',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headline4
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
                            ],
                          ),
                          const SizedBox(height: 30),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary,
                                    width: 0.5,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'السعر النهائي:',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headline4,
                                    ),
                                    Helper.getPrice(
                                      300,
                                      context,
                                      style:
                                      Theme.of(context).textTheme.headline4,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'سيتم عرض فلاشات سريعة بشكل يومي ومجاني قبل بدء العرض الأساسي',
                                    style:
                                    Theme.of(context).primaryTextTheme.subtitle2,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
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
