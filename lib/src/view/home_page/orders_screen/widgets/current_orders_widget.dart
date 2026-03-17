import 'package:flutter/material.dart';

import '../orders_screen.dart';

class CurrentOrdersWidget extends StatelessWidget {
  const CurrentOrdersWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: 10,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return Column(
          children: [
            SizedBox(height: index == 0 ? 20 : 0),
            Container(
              padding: const EdgeInsets.only(bottom: 10),
              child: OrderWidget(
                orderNumber: index,
                typesOfServices: const ['راديو', 'تلفزيون', 'رسائل', 'طرقي'],
                orderPrice: 300,
                date: DateTime.now(),
                paymentMethod: 'فاتورة',
                orderStatus: 'قيد المعالجة',
                additionalDetails: 'أرجو الواصل',
              ),
            ),
          ],
        );
      },
    );
  }
}
