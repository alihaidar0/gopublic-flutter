import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../widgets/area_widget.dart';

class GODWSelectPlacesItemWidget extends StatelessWidget {
  final String province;
  final List<String> areas;
  final VoidCallback showBottomSheet;

  const GODWSelectPlacesItemWidget({
    Key? key,
    required this.province,
    required this.areas,
    required this.showBottomSheet,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(
                  province,
                  style: Theme.of(context).textTheme.headline3,
                ),
                IconButton(
                  icon: Icon(
                    Icons.add_circle_outline_sharp,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  padding: EdgeInsets.zero,
                  onPressed: showBottomSheet,
                ),
              ],
            ),
            areas.isNotEmpty
                ? Text(
                    S.of(context).numberOfRegions +
                        ": " +
                        areas.length.toString(),
                    style: Theme.of(context).textTheme.headline6,
                  )
                : const SizedBox(),
          ],
        ),
        if (areas.isNotEmpty)
          Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 10.0,
            children: List<Widget>.generate(areas.length, (int index) {
              return AreaWidget(
                area: areas[index],
                pressed: () {},
              );
            }),
          )
        else
          const SizedBox(),
      ],
    );
  }
}
