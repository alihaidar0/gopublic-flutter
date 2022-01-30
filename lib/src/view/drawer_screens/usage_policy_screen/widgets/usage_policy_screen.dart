import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class UsagePolicyScreen extends StatelessWidget {
  const UsagePolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).usagePolicy),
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
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Image.asset(
                    'assets/img/logo.png',
                    height: deviceData.screenHeight * 0.15,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    'الأحكام:',
                    style: Theme.of(context).textTheme.headline3,
                  ),
                ),
                Text(
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية'
                  '\n'
                  'تقدم شركة غو ببليك خدمات اعلانية أينما كنت وبأسعار منافسة للغاية',
                  style: Theme.of(context).primaryTextTheme.headline4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
