import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/utils.dart';

class OrderBillDetailsWidget extends StatelessWidget {
  final double totalServices;
  final double goPublicDiscount;
  final double totalBeforeTax;
  final double finalTotal;

  const OrderBillDetailsWidget({
    Key? key,
    required this.totalServices,
    required this.goPublicDiscount,
    required this.totalBeforeTax,
    required this.finalTotal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).billDetails + ":  ",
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
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Helper.getPrice(
                    goPublicDiscount,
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
                    S.of(context).totalBeforeTax + ":",
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Helper.getPrice(
                    totalBeforeTax,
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
                    S.of(context).finalTotal + ":",
                    style: Theme.of(context).textTheme.headline4?.merge(
                          TextStyle(
                            color: Theme.of(context).hoverColor,
                          ),
                        ),
                  ),
                  Helper.getPrice(
                    finalTotal,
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).paymentMethod + ":",
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Text(
                    "  ",
                    style: Theme.of(context).textTheme.headline4,
                  ),
                  Text(
                    S.of(context).bill,
                    style: Theme.of(context).textTheme.headline4,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).additionalDetails + ": ",
                    style: Theme.of(context).primaryTextTheme.headline4,
                  ),
                  Expanded(
                    child: Text(
                      ' أرجو اعلامي بالترتيبات اللازمة للمقابلة مع العلم اني'
                      'متاح في أيام العطل للتواصل',
                      style: Theme.of(context).textTheme.headline4,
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
