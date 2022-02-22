import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/device_config.dart';
import 'e_marketing_order_widget.dart';
import 'order_bill_details_widget.dart';
import 'outdoor_order_widget.dart';
import 'radio_order_widget.dart';
import 'sms_order_widget.dart';

class OrderDetailsScreen extends StatelessWidget {
  final int orderNumber;

  const OrderDetailsScreen({
    Key? key,
    required this.orderNumber,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            S.of(context).order +
                ' ' +
                S.of(context).num +
                ' ' +
                '$orderNumber',
          ),
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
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
              children: [
                Text(
                  S.of(context).orderDetails + ":",
                  style: Theme.of(context).primaryTextTheme.headline2,
                ),
                const RadioOrderWidget(
                  number: 3,
                  price: 9000,
                ),
                const OutdoorOrderWidget(
                  number: 3,
                  price: 9000,
                ),
                const SmsOrderWidget(
                  number: 1,
                  price: 500,
                ),
                const EMarketingOrderWidget(
                  number: 3,
                  price: 500,
                ),
                const SizedBox(height: 10),
                const OrderBillDetailsWidget(
                  totalServices: 1500,
                  goPublicDiscount: 150,
                  totalBeforeTax: 1350,
                  finalTotal: 1309.5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
