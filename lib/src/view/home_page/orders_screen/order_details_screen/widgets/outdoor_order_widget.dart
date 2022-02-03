import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/helper.dart';
import 'outdoor_order_grid_widget.dart';
import 'outdoor_order_single_car_widget.dart';
import 'outdoor_order_single_panel_widget.dart';

class OutdoorOrderWidget extends StatelessWidget {
  final int number;
  final double price;

  const OutdoorOrderWidget({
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
            S.of(context).outdoor + ":",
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
        OutdoorOrderSinglePanelWidget(),
        SizedBox(height: 10),
        OutdoorOrderSingleCarWidget(),
        SizedBox(height: 10),
        OutdoorOrderGridWidget(),
        SizedBox(height: 10),
      ],
    );
  }
}
