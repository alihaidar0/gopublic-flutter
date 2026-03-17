import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../radio_wizard.dart';

class NarrationsRadioScreen extends StatelessWidget {
  const NarrationsRadioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    final List<String> radiosPng = [
      "assets/img/radios/shamfm.png",
      "assets/img/radios/almadina.png",
      "assets/img/radios/ninar.png",
      "assets/img/radios/shamfm.png",
      "assets/img/radios/almadina.png",
      "assets/img/radios/ninar.png",
    ];
    final List<String> radiosName = [
      "شام اف ام",
      "المدينة اف ام",
      "نينار اف ام",
      "شام اف ام",
      "المدينة اف ام",
      "نينار اف ام",
    ];
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).radios,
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
                    S.of(context).availableRadios + ':',
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Column(
                  children: List<Widget>.generate(radiosPng.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: RadiosWidget(
                          radioName: radiosName[index],
                          radioImage: radiosPng[index],
                          width: deviceData.screenWidth,
                          onTapDemand: () {
                            Navigator.of(context).pushNamed(
                                '/rwNarrationsDatesAndQuantitiesScreen');
                          },
                          onTapReview: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: true,
                              backgroundColor: Colors.transparent,
                              barrierColor:
                                  Theme.of(context).colorScheme.surface,
                              builder: (context) => buildDetailSheet(
                                context,
                                deviceData.screenHeight,
                                deviceData.screenWidth,
                                'شام اف ام',
                              ),
                            );
                          }),
                    );
                  }),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDetailSheet(
      context, double height, double width, String radioName) {
    final List<String> programsImage = [
      "assets/img/radios/1.png",
      "assets/img/radios/2.png",
      "assets/img/radios/3.png",
      "assets/img/radios/4.png",
      "assets/img/radios/1.png",
      "assets/img/radios/2.png",
    ];
    final List<String> programsName = [
      "المختار",
      "الأبراج",
      "GoPublic",
      "ستروبيا",
      "المختار",
      "الأبراج",
    ];
    return SizedBox(
      height: height * 0.95,
      child: Column(
        children: [
          Container(
            width: width * 0.3,
            height: 5,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(2)),
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),
          const SizedBox(height: 3),
          Expanded(
            child: Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(10)),
                color: Theme.of(context).colorScheme.onBackground,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Text(
                        radioName,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/img/radios/big-shamfm.png',
                              fit: BoxFit.cover,
                              height: width * 0.45,
                              width: width,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'خيارات البث:',
                                style: Theme.of(context).textTheme.overline,
                              ),
                              Text(
                                'إذاعة + تلفزيون',
                                style: Theme.of(context).textTheme.overline,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'التردد:',
                                style: Theme.of(context).textTheme.overline,
                              ),
                              Text(
                                '88.7',
                                style: Theme.of(context).textTheme.overline,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'منصات التواص الاجتماعي:',
                                style: Theme.of(context).textTheme.overline,
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 16,
                                    width: 16,
                                    padding: const EdgeInsets.all(1),
                                    margin: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(8)),
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        width: 1,
                                      ),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onBackground,
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/icons/radio/facebook.svg',
                                    ),
                                  ),
                                  Container(
                                    height: 16,
                                    width: 16,
                                    padding: const EdgeInsets.all(1),
                                    margin: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(8)),
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        width: 1,
                                      ),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onBackground,
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/icons/radio/instagram.svg',
                                    ),
                                  ),
                                  Container(
                                    height: 16,
                                    width: 16,
                                    padding: const EdgeInsets.all(1),
                                    margin: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(8)),
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        width: 1,
                                      ),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onBackground,
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/icons/radio/net.svg',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'أماكن التغطية:',
                                style: Theme.of(context).textTheme.overline,
                              ),
                              Row(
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
                                        vertical: 1, horizontal: 3),
                                    child: Center(
                                      child: Text(
                                        'دمشق',
                                        style: Theme.of(context)
                                            .textTheme
                                            .subtitle2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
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
                                        vertical: 1, horizontal: 3),
                                    child: Center(
                                      child: Text(
                                        'حمص',
                                        style: Theme.of(context)
                                            .textTheme
                                            .subtitle2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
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
                                        vertical: 1, horizontal: 3),
                                    child: Center(
                                      child: Text(
                                        'حماه',
                                        style: Theme.of(context)
                                            .textTheme
                                            .subtitle2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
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
                                        vertical: 1, horizontal: 3),
                                    child: Center(
                                      child: Text(
                                        'حلب',
                                        style: Theme.of(context)
                                            .textTheme
                                            .subtitle2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Text(
                                'البرامج:',
                                style: Theme.of(context).textTheme.headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 20.0,
                            children: List<Widget>.generate(programsName.length,
                                    (int index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                                    child: RadioProgramWidget(
                                      name: programsName[index],
                                      image: programsImage[index],
                                      size: width *0.4,
                                      onTap: (){},
                                    ),
                                  );
                                }),
                          ),
                          const SizedBox(height: 10),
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
