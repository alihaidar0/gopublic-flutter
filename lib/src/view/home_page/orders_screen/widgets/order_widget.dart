import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';

class OrderWidget extends StatelessWidget {
  final int orderNumber;
  final List<String> typesOfServices;
  final double orderPrice;
  final DateTime date;
  final String paymentMethod;
  final String orderStatus;
  final String additionalDetails;

  const OrderWidget(
      {Key? key,
      required this.orderNumber,
      required this.typesOfServices,
      required this.orderPrice,
      required this.date,
      required this.paymentMethod,
      required this.orderStatus,
      required this.additionalDetails})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).orderNumber + ":  " + " $orderNumber",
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
              Table(
                columnWidths: const {1: FractionColumnWidth(0.7)},
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  TableRow(
                    children: [
                      Text(
                        S.of(context).typesOfServices + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Wrap(
                        spacing: 8.0,
                        children: List<Widget>.generate(typesOfServices.length,
                            (int index) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10.0)),
                              border: Border.all(
                                  color: Theme.of(context).hoverColor),
                            ),
                            child: Text(
                              typesOfServices[index],
                              style: Theme.of(context).textTheme.subtitle1,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text(
                        S.of(context).orderPrice + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Helper.getPrice(orderPrice, context),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text(
                        S.of(context).orderDate + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Text(
                        DateFormat('yyyy-MM-dd').format(date),
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text(
                        S.of(context).paymentMethod + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Text(
                        paymentMethod,
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text(
                        S.of(context).orderStatus + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Text(
                        orderStatus,
                        style: Theme.of(context).textTheme.headline5?.merge(
                              TextStyle(color: Theme.of(context).hoverColor),
                            ),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text(
                        S.of(context).additionalDetails + ":",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                      Text(
                        additionalDetails,
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SubmitButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed('/orderDetailsScreen',
                          arguments: orderNumber);
                    },
                    text: S.of(context).show,
                    style: const TextStyle(
                      fontFamily: 'AwanZaman',
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
