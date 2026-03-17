import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';
import '../../outdoor_wizard.dart';

class OAODWSelectPlacesWidget extends StatelessWidget {
  const OAODWSelectPlacesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).pleaseAddTheAppropriateAreasForTheAdvertisingCampaign,
          style: Theme.of(context).textTheme.headline6,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List<Widget>.generate(3, (int index) {
            return Column(
              children: [
                OAODWSelectPlacesItemWidget(
                  province: 'دمشق',
                  areas: const [
                    'جرمانة',
                    'جرمانة',
                    'الكسوة',
                    'النبك',
                    'دير عطية',
                    'جرمانة',
                  ],
                  showBottomSheet: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    enableDrag: true,
                    backgroundColor: Colors.transparent,
                    barrierColor: Theme.of(context).colorScheme.surface,
                    builder: (context) => buildSheet(
                      context,
                      deviceData.screenHeight,
                      deviceData.screenWidth,
                      Theme.of(context).colorScheme.onBackground,
                      'دمشق',
                    ),
                  ),
                ),
                index < 2
                    ? const Divider(
                        height: 8,
                        thickness: 1,
                        color: Colors.white,
                      )
                    : const SizedBox(),
              ],
            );
          }),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SubmitButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/oaodwCampaignItemsScreen');
                },
                text: S.of(context).next),
          ],
        ),
      ],
    );
  }

  Widget buildSheet(
          context, double height, double width, Color color, String province) =>
      SizedBox(
        height: height * 0.7,
        child: Column(
          children: [
            Container(
              width: width * 0.3,
              height: 5,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(2)),
                color: color,
              ),
            ),
            const SizedBox(height: 3),
            Container(
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(10)),
                color: color,
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).province + ': ',
                    style: Theme.of(context).textTheme.headline1,
                  ),
                  Text(
                    province,
                    style: Theme.of(context).textTheme.headline1?.merge(
                          TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: width,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/img/background.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).enterTheAreaName + ': ',
                          style: Theme.of(context).textTheme.headline1,
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          child: TextFormField(
                            keyboardType: TextInputType.text,
                            style: Theme.of(context).textTheme.headline4,
                            onChanged: (value) {},
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SubmitButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        text: S.of(context).confirm,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}
