import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';

class CartPaymentMethodWidget extends StatelessWidget {
  const CartPaymentMethodWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).chooseAPaymentMethod + ":  ",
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "  • ",
                        style: Theme.of(context).textTheme.headline3,
                      ),
                      Text(
                        S.of(context).bill,
                        style: Theme.of(context).textTheme.headline4,
                      ),
                    ],
                  ),
                  Image.asset(
                    'assets/img/bill.png',
                    width: 90,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "  • ",
                        style: Theme.of(context).textTheme.headline3?.merge(
                              TextStyle(
                                color: Theme.of(context).hoverColor,
                              ),
                            ),
                      ),
                      Text(
                        S.of(context).cash,
                        style: Theme.of(context).textTheme.headline4?.merge(
                              TextStyle(
                                color: Theme.of(context).hoverColor,
                              ),
                            ),
                      ),
                    ],
                  ),
                  Image.asset(
                    'assets/img/cash.png',
                    width: 90,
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
