import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/l10n.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.only(left: 20, top: 5, right: 20, bottom: 5),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(bottom: 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/img/profile.png',
                  height: 150,
                  width: 150,
                ),
                Column(
                  children: <Widget>[
                    Text(
                      'عبد الله عبد الله',
                      style: Theme.of(context).primaryTextTheme.headline3,
                    ),
                    MaterialButton(
                      elevation: 0,
                      onPressed: () {},
                      height: 40,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            S.of(context).logout,
                            style: Theme.of(context).primaryTextTheme.subtitle1,
                          ),
                          Icon(
                            Icons.exit_to_app_outlined,
                            color: Theme.of(context).colorScheme.onPrimary,
                            size: 24,
                          ),
                        ],
                      ),
                      shape: const StadiumBorder(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ListTile(
            visualDensity: const VisualDensity(vertical: -4),
            onTap: () {
              Navigator.of(context).pushNamed('/notificationsScreen');
            },
            leading: SvgPicture.asset(
              'assets/icons/drawer-icon/notifications.svg',
              height: 20,
            ),
            title: Text(
              S.of(context).notifications,
              style: Theme.of(context).primaryTextTheme.headline5,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            visualDensity: const VisualDensity(vertical: -4),
            onTap: () {
              Navigator.of(context).pushNamed('/advertisingPlanScreen');
            },
            leading: SvgPicture.asset(
              'assets/icons/drawer-icon/calendar.svg',
              height: 20,
            ),
            title: Text(
              S.of(context).advertisingPlan,
              style: Theme.of(context).primaryTextTheme.headline5,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            visualDensity: const VisualDensity(vertical: -4),
            onTap: () {
              Navigator.of(context).pushNamed('/aboutUsScreen');
            },
            leading: SvgPicture.asset(
              'assets/icons/drawer-icon/info.svg',
              height: 20,
            ),
            title: Text(
              S.of(context).aboutTheApp,
              style: Theme.of(context).primaryTextTheme.headline5,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            visualDensity: const VisualDensity(vertical: -4),
            onTap: () {
              Navigator.of(context).pushNamed('/usagePolicyScreen');
            },
            leading: SvgPicture.asset(
              'assets/icons/drawer-icon/book.svg',
              height: 20,
            ),
            title: Text(
              S.of(context).termsAndConditions,
              style: Theme.of(context).primaryTextTheme.headline5,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            visualDensity: const VisualDensity(vertical: -4),
            onTap: () {
              Navigator.of(context).pushNamed('/settingsScreen');
            },
            leading: SvgPicture.asset(
              'assets/icons/drawer-icon/settings.svg',
              height: 20,
            ),
            title: Text(
              S.of(context).settings,
              style: Theme.of(context).primaryTextTheme.headline5,
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/img/logo.svg',
                  height: 50,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Text(
                    'جميع الحقوق محفوظة لشركة'
                    '\n'
                    ' الإعلانية .....',
                    style: Theme.of(context).primaryTextTheme.headline5,
                    textAlign: TextAlign.center,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3.0),
                  child: Text(
                    'دمشق - شارع العابد  ص.ب: 2056'
                    '\n'
                    'رقم الهاتف: 4472026-011'
                    '\n'
                    'رقم الموبايل: 080111-0994',
                    style: Theme.of(context).textTheme.headline6,
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 3.0,
                    horizontal: 50,
                  ),
                  child: Column(
                    children: [
                      Text(
                        S.of(context).or +
                            '\n' +
                            S.of(context).contactUsVia +
                            ":",
                        style: Theme.of(context).primaryTextTheme.headline4,
                        textAlign: TextAlign.center,
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(
                              'assets/icons/drawer-icon/facebook.svg',
                              height: 30,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(
                              'assets/icons/drawer-icon/instagram.svg',
                              height: 30,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(
                              'assets/icons/drawer-icon/whatsapp.svg',
                              height: 30,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
