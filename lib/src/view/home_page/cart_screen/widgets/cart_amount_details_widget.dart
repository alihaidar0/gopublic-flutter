import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class CartAmountDetailsWidget extends StatelessWidget {
  final double totalServices;
  final double goPublicDiscount;
  final double finalTotal;

  const CartAmountDetailsWidget({
    Key? key,
    required this.totalServices,
    required this.goPublicDiscount,
    required this.finalTotal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).amountDetails + ":  ",
          style: Theme.of(context).textTheme.headline3,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Theme.of(context).hoverColor),
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).totalServices + ":",
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Helper.getPrice(
                    totalServices,
                    context,
                    style: Theme.of(context).textTheme.headline4,
                  )
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).goPublicDiscount + ":",
                    style: Theme.of(context).textTheme.headline4?.merge(
                          TextStyle(
                            color: Theme.of(context).hoverColor,
                          ),
                        ),
                  ),
                  Helper.getPrice(
                    goPublicDiscount,
                    context,
                    style: Theme.of(context).textTheme.headline4?.merge(
                          TextStyle(
                            color: Theme.of(context).hoverColor,
                          ),
                        ),
                  )
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).finalTotal + ":",
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Helper.getPrice(
                    finalTotal,
                    context,
                    style: Theme.of(context).textTheme.headline4,
                  )
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(""),
                  SizedBox(
                    width: deviceData.screenWidth * 0.25,
                    child: Text(
                      'الأسعار تشمل كافة الرسوم والضرائب',
                      style: Theme.of(context).textTheme.headline5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
