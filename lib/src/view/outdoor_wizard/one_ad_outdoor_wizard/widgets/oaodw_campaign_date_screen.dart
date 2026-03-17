import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';
import '../../outdoor_wizard.dart';

class OAODWCampaignDateScreen extends StatelessWidget {
  const OAODWCampaignDateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).outdoorAds,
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
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                StepperWidget(
                  totalNum: 4,
                  currentNum: 2,
                  names: [
                    S.of(context).campaignType,
                    S.of(context).campaignStartDate,
                    S.of(context).campaignLocations,
                    S.of(context).ads,
                  ],
                  width: deviceData.screenWidth - 40,
                ),
                const SizedBox(height: 10),
                Text(
                  S.of(context).selectTheStartDateOfTheAdvertisingCampaign +
                      ':',
                  style: Theme.of(context).primaryTextTheme.headline1,
                ),
                const SizedBox(height: 5),
                Text(
                  S
                      .of(context)
                      .youCanChooseASinglePanelOrAGridOfPredefinedPanels,
                  style: Theme.of(context).textTheme.headline6,
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).campaignStartDate + ':',
                      style: Theme.of(context).textTheme.headline3,
                    ),
                    BlocBuilder<OneAdOutdoorWizardBloc,
                        OneAdOutdoorWizardState>(
                      builder: (context, gridOutdoorWizardState) {
                        return DatePickerWidget(
                          deliveryDay: gridOutdoorWizardState.date,
                          label: '',
                          size: 200,
                          onChanged: (deliveryDay) {
                            context.read<OneAdOutdoorWizardBloc>().add(
                                OneAdOutdoorChangeDateEvent(date: deliveryDay));
                          },
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).campaignDuration + ':',
                      style: Theme.of(context).textTheme.headline3,
                    ),
                    BlocBuilder<OneAdOutdoorWizardBloc,
                        OneAdOutdoorWizardState>(
                      builder: (context, gridOutdoorWizardState) {
                        return CounterWidget(
                          duration: gridOutdoorWizardState.duration,
                          width: 130,
                          increment: () {
                            context
                                .read<OneAdOutdoorWizardBloc>()
                                .add(OneAdOutdoorIncrementEvent());
                          },
                          decrement: () {
                            context
                                .read<OneAdOutdoorWizardBloc>()
                                .add(OneAdOutdoorDecrementEvent());
                          },
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(onPressed: () {}, text: S.of(context).confirm),
                  ],
                ),
                BlocBuilder<OneAdOutdoorWizardBloc, OneAdOutdoorWizardState>(
                  builder: (context, gridOutdoorWizardState) {
                    return InvalidDateWidgets(
                      chosen: 1,
                      invalidDate: DateTime.now(),
                      dates: [
                        DateTime.now(),
                        DateTime.now(),
                        DateTime.now(),
                        DateTime.now(),
                        DateTime.now(),
                      ],
                      areas: const [
                        'دمشق - ريف دمشق - حلب ',
                        'دمشق - ريف دمشق - حلب - طرطوس - اللاذقية - حماه - حمص ',
                        'دمشق - ريف دمشق - حماه - حمص ',
                        'دمشق - ريف دمشق - حلب - طرطوس - حماه - حمص - حماه - حمص - حماه - حمص ',
                        'دمشق - ريف دمشق - حلب ',
                      ],
                      onPressed: (index) {},
                    );
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SubmitButton(
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed('/oaodwCampaignPlacesScreen');
                        },
                        text: S.of(context).next),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
