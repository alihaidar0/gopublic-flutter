import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/device_config.dart';
import '../../../widgets/submit_button.dart';
import '../../../widgets/dialog_widget.dart';
import 'cart_amount_details_widget.dart';
import 'cart_payment_method_widget.dart';
import 'outdoor_cart_widget.dart';
import 'radio_cart_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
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
            padding: const EdgeInsets.only(
                left: 25.0, top: 10.0, right: 25.0, bottom: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  S.of(context).youHaveInCart + ":",
                  style: Theme.of(context).primaryTextTheme.headline2,
                ),
                const RadioCartWidget(
                  number: 3,
                  price: 9000,
                ),
                const OutdoorCartWidget(
                  number: 3,
                  price: 9000,
                ),
                const SizedBox(height: 10),
                const CartAmountDetailsWidget(
                  finalTotal: 1500,
                  goPublicDiscount: 150,
                  totalServices: 1350,
                ),
                const SizedBox(height: 10),
                const CartPaymentMethodWidget(),
                const SizedBox(height: 15),
                Center(
                  child: SubmitButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => DialogWidget(
                          title: S
                              .of(context)
                              .theRequestHasBeenSuccessfullyInstalled,
                          subTitle:
                              'يرجى تسديد دفعة 50% خلال 24 ساعة ليتم حجز  كافة تفاصيل الحملة',
                          textFirstButton: S.of(context).backToMain,
                          textSecondButton: S.of(context).anotherRequest,
                        ),
                      );
                    },
                    text: S.of(context).confirmation,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
