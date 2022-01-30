import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../notifications_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).notifications),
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
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: 10,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  SizedBox(height: index == 0 ? 20 : 0),
                  Container(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: NotificationWidget(
                      text: 'الإشعار: $index',
                      date: DateTime.now(),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
