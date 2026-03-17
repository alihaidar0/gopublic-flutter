import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/l10n.dart';
import '../../../utils/utils.dart';
import '../radio_wizard.dart';

class RadioWizardScreen extends StatelessWidget {
  const RadioWizardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).radioAds,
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
                    S.of(context).chooseTheTypeOfRadioAds + ':',
                    style: Theme.of(context).textTheme.headline1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/narrationsRadioScreen');
                      },
                      category: S.of(context).narrations,
                      image: 'assets/img/radio/narrations.png',
                    ),
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context).pushNamed('/hostingRadioScreen');
                      },
                      category: S.of(context).hosting,
                      image: 'assets/img/radio/hosting.png',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/sponsorshipRadioScreen');
                      },
                      category: S.of(context).sponsoringAParagraph,
                      image: 'assets/img/radio/sponsorship.png',
                    ),
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/recordingRadioScreen');
                      },
                      category: S.of(context).adRecording,
                      image: 'assets/img/radio/recording.png',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/outdoorStreamingScreen');
                      },
                      category: S.of(context).outdoorStreaming,
                      image: 'assets/img/radio/outdoor-streaming.png',
                    ),
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/tvRadioScreen');
                      },
                      category: S.of(context).tvAd,
                      image: 'assets/img/radio/tv.png',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RadioWizardWidget(
                      size: deviceData.screenWidth * 0.4,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/quickNewsRadioScreen');
                      },
                      category: S.of(context).quickNews,
                      image: 'assets/img/radio/quick-news.png',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
