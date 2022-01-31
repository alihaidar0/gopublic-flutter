import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';
import '../../../src.dart';

class OutdoorWizardScreen extends StatelessWidget {
  const OutdoorWizardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).outdoorAds),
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
                Center(
                  child: Text(
                    S.of(context).selectTheTypeOfOutdoorAdvertising,
                    style: Theme.of(context).primaryTextTheme.headline1,
                  ),
                ),
                SizedBox(height: deviceData.screenHeight * 0.2),
                Center(
                  child: Text(
                    S
                        .of(context)
                        .youCanChooseASinglePanelOrAGridOfPredefinedPanels,
                    style: Theme.of(context).textTheme.headline3,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: deviceData.screenHeight * 0.3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(onPressed: () {}, text: S.of(context).panel),
                    SizedBox(width: deviceData.screenWidth * 0.15),
                    SubmitButton(onPressed: () {}, text: S.of(context).grid)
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
