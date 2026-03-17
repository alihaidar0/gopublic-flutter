import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/l10n.dart';
import '../../../utils/utils.dart';
import '../../widgets/widgets.dart';

class OutdoorWizardScreen extends StatelessWidget {
  const OutdoorWizardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                StepperWidget(
                  totalNum: 4,
                  currentNum: 1,
                  names: [
                    S.of(context).campaignType,
                    S.of(context).campaignStartDate,
                    S.of(context).campaignLocations,
                    S.of(context).ads,
                  ],
                  width: deviceData.screenWidth - 40,
                ),
                const SizedBox(height: 40),
                Center(
                  child: Text(
                    S.of(context).selectTheTypeOfOutdoorAdvertising,
                    style: Theme.of(context).primaryTextTheme.headline1,
                  ),
                ),
                const SizedBox(height: 150),
                Center(
                  child: Text(
                    S
                        .of(context)
                        .youCanChooseASinglePanelOrAGridOfPredefinedPanels,
                    style: Theme.of(context).textTheme.headline3,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 150),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed('/oaodwCampaignDateScreen');
                        },
                        text: S.of(context).panel),
                    SizedBox(width: deviceData.screenWidth * 0.15),
                    SubmitButton(
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed('/godwCampaignDateScreen');
                        },
                        text: S.of(context).grid)
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
