import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';
import '../../outdoor_wizard.dart';

class OAODWReviewScreen extends StatelessWidget {
  const OAODWReviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).orderReview,
            style: Theme.of(context).primaryTextTheme.headline1,
          ),
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
              color: Theme.of(context).colorScheme.onPrimary,
              height: 25,
              width: 25,
            ),
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/homePage',
                (Route<dynamic> route) => false,
              );
            },
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(
                height: 1,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ),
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
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.only(top: 15, bottom: 20),
                  child: Text(
                    S
                        .of(context)
                        .pleaseReviewTheOrderAndMakeSureOfAllTheInformationBeforeAddingToCart,
                    style: Theme.of(context).textTheme.headline3,
                  ),
                ),
                Column(
                  children: List<Widget>.generate(2, (int index) {
                    return const OAODWReviewItemWidget();
                  }),
                ),
                const SizedBox(height: 5),
                Center(
                  child: SubmitButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => DialogWidget(
                          title: S.of(context).successfullyAddedToCart,
                          textFirstButton: S.of(context).cartReview,
                          textSecondButton: S.of(context).anotherRequest,
                        ),
                      ).then((value) {
                        if (value == 'firstButton') {
                          Navigator.of(context).pushNamed('/homePage');
                        }
                        if (value == 'secondButton') {
                          Navigator.of(context).pushNamed('/categoriesScreen');
                        }
                      });
                    },
                    text: S.of(context).addToCart,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
