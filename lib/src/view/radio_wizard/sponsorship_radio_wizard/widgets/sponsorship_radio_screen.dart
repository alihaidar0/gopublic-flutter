import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';
import '../../radio_wizard.dart';

class SponsorshipRadioScreen extends StatelessWidget {
  const SponsorshipRadioScreen({Key? key}) : super(key: key);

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
                                '/rwSponsorshipProgramsScreen');
                          },
                          onTapReview: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: true,
                              backgroundColor: Colors.transparent,
                              barrierColor:
                              Theme.of(context).colorScheme.surface,
                              builder: (context) => buildReviewSheet(
                                context,
                                deviceData.screenHeight,
                                deviceData.screenWidth,
                                'المختار',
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

  Widget buildReviewSheet(
      context, double height, double width, String programName) {
    return SizedBox(
      height: height * 0.85,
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
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                image: DecorationImage(
                  image: AssetImage('assets/img/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Text(
                        programName,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Container(
                            width: width * 0.4,
                            height: width * 0.4,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                  Radius.circular(width * 0.2)),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 4,
                              ),
                              color: Theme.of(context).colorScheme.onBackground,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(width * 0.2),
                              child: Center(
                                child: Image.asset(
                                  "assets/img/radios/11.png",
                                  fit: BoxFit.cover,
                                  height: width * 0.4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'تاريخ الرعاية:',
                                style: Theme.of(context).textTheme.headline2,
                              ),
                              DatePickerWidget(
                                deliveryDay: DateTime.now(),
                                label: '',
                                size: 160,
                                onChanged: (deliveryDay) {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'مدة الرعاية (دقيقة):',
                                style: Theme.of(context).textTheme.headline2,
                              ),
                              CounterWidget(
                                duration: 14,
                                width: 160,
                                increment: () {},
                                decrement: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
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
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SubmitButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    text: S.of(context).next,
                                  ),
                                ],
                              ),
                            ),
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
