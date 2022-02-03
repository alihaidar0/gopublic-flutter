import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/helper.dart';
import 'radio_order_external_widget.dart';
import 'radio_order_facebook_widget.dart';
import 'radio_order_host_widget.dart';
import 'radio_order_newscast_widget.dart';
import 'radio_order_recording_widget.dart';
import 'radio_order_sponsor_widget.dart';

class RadioOrderWidget extends StatelessWidget {
  final int number;
  final double price;

  const RadioOrderWidget({
    Key? key,
    required this.number,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            S.of(context).radio + ":",
            style: Theme.of(context).textTheme.headline3,
          ),
          const SizedBox(width: 5),
          Text(
            "(",
            style: Theme.of(context).textTheme.headline5,
          ),
          Text(
            S.of(context).number + ": ",
            style: Theme.of(context).primaryTextTheme.headline5,
          ),
          Text(
            number.toString(),
            style: Theme.of(context).textTheme.headline5,
          ),
          const SizedBox(width: 10),
          Text(
            S.of(context).price + ": ",
            style: Theme.of(context).textTheme.headline5,
          ),
          Helper.getPrice(
            price,
            context,
            style: Theme.of(context).textTheme.headline5,
          ),
          Text(
            ")",
            style: Theme.of(context).textTheme.headline5,
          ),
        ],
      ),
      children: const [
        RadioOrderHostWidget(),
        SizedBox(height: 10),
        RadioOrderNewscastWidget(),
        SizedBox(height: 10),
        RadioOrderSponsorWidget(),
        SizedBox(height: 10),
        RadioOrderFacebookWidget(),
        SizedBox(height: 10),
        RadioOrderRecordingWidget(),
        SizedBox(height: 10),
        RadioOrderExternalWidget(),
        SizedBox(height: 10),
      ],
    );
  }
}
