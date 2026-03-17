import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class GODWCampaignItemsAdDetailWidget extends StatelessWidget {
  const GODWCampaignItemsAdDetailWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return Container(
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.white, width: 0.3))),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/img/wizard/1.png',
              fit: BoxFit.cover,
              height: deviceData.screenWidth * 0.3,
              width: deviceData.screenWidth * 0.5,
            ),
          ),
          const SizedBox(width: 5),
          SizedBox(
            height: deviceData.screenWidth * 0.3,
            width: deviceData.screenWidth * 0.39,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: deviceData.screenWidth * 0.25,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).panel + ' 6X3',
                            style: Theme.of(context).textTheme.headline4,
                          ),
                          Text(
                            'جرمانا - ساحة الشهداء',
                            style: Theme.of(context).textTheme.subtitle1,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/grid_ad_item_details/map.svg',
                          height: 25,
                          width: 25,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          S.of(context).review,
                          style: Theme.of(context).textTheme.subtitle1?.merge(
                                TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 40,
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/grid_ad_item_details/vision.svg',
                            height: 22,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '500 ' + S.of(context).carHour,
                            style: Theme.of(context).textTheme.overline,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/grid_ad_item_details/size.svg',
                            height: 22,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '8X4 م2',
                            style: Theme.of(context).textTheme.overline,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/grid_ad_item_details/lit.svg',
                            height: 22,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            S.of(context).lit,
                            style: Theme.of(context).textTheme.overline,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
