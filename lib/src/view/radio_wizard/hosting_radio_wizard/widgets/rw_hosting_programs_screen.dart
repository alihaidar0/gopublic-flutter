import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../../widgets/widgets.dart';
import '../../widgets/widgets.dart';

class RWHostingProgramsScreen extends StatelessWidget {
  const RWHostingProgramsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      "المختار",
      "ستروبيا",
    ];
    final List<String> radiosPng = [
      "assets/img/radios/5.png",
      "assets/img/radios/6.png",
      "assets/img/radios/7.png",
    ];
    final List<String> radiosName = [
      "المختار",
      "الأبراج",
      "ستروبيا",
    ];
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onBackground,
          title: Text(
            S.of(context).hosting,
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
          child: Stack(
            alignment: AlignmentDirectional.topCenter,
            children: [
              SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 10, bottom: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      color: Colors.grey.withOpacity(0.5),
                      child: SelectedRadioProgramsCarouselWidget(
                        labels: labels,
                        onPressed: (String ad) {},
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'البرامج المتاحة في إذاعة شام اف ام:',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .headline3,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Column(
                                children: List<Widget>.generate(
                                    radiosPng.length, (index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: RWHostingProgramWidget(
                                        radioName: radiosName[index],
                                        radioImage: radiosPng[index],
                                        width: deviceData.screenWidth,
                                        onTapDemand: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            enableDrag: true,
                                            backgroundColor: Colors.transparent,
                                            barrierColor: Theme.of(context)
                                                .colorScheme
                                                .surface,
                                            builder: (context) =>
                                                buildDemandSheet(
                                              context,
                                              deviceData.screenHeight,
                                              deviceData.screenWidth,
                                              'المختار',
                                            ),
                                          );
                                        },
                                        onTapReview: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            enableDrag: true,
                                            backgroundColor: Colors.transparent,
                                            barrierColor: Theme.of(context)
                                                .colorScheme
                                                .surface,
                                            builder: (context) =>
                                                buildReviewSheet(
                                              context,
                                              deviceData.screenHeight,
                                              deviceData.screenWidth,
                                              'المختار',
                                            ),
                                          );
                                        }),
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: GestureDetector(
                  child: Container(
                    width: deviceData.screenWidth,
                    height: 45,
                    color: Theme.of(context).hoverColor,
                    child: Center(
                      child: Text(
                        S.of(context).next,
                        style: Theme.of(context).primaryTextTheme.headline3,
                      ),
                    ),
                  ),
                  onTap: () {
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReviewSheet(
      context, double height, double width, String programName) {
    return SizedBox(
      height: height * 0.8,
      child: Column(
        children: [
          Container(
            width: width * 0.3,
            height: 5,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(2)),
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),
          const SizedBox(height: 3),
          Expanded(
            child: Container(
              width: width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                image: DecorationImage(
                  image: AssetImage('assets/img/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Text(
                        programName,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: width * 0.4,
                                height: width * 0.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width * 0.2)),
                                  border: Border.all(
                                    color: Theme.of(context).colorScheme.secondary,
                                    width: 4,
                                  ),
                                  color: Theme.of(context).colorScheme.onBackground,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(width * 0.2),
                                  child: Center(
                                    child: Image.asset(
                                      "assets/img/radios/1.png",
                                      fit: BoxFit.cover,
                                      height: width * 0.4,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Text(
                                'تقديم:',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline4,
                              ),
                              Text(
                                'باسل محرز',
                                style: Theme.of(context).textTheme.headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Text(
                                'نوع البرنامج:',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline4,
                              ),
                              Text(
                                'اجتماعي',
                                style: Theme.of(context).textTheme.headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'أوقات العرض:',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            alignment: WrapAlignment.start,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            spacing: 10,
                            children: List<Widget>.generate(8, (index) {
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                    width: 0.5,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 5),
                                margin: const EdgeInsets.symmetric(vertical: 3),
                                child: Column(
                                  children: [
                                    Text(
                                      'السبت',
                                      style:
                                          Theme.of(context).textTheme.headline6,
                                    ),
                                    Text(
                                      '09:00',
                                      style:
                                          Theme.of(context).textTheme.headline6,
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'تفاصيل البرنامج:',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline4,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'المختار مع باسل محرز من الأحد إلى الأربعاء الثالثة عصراً',
                                style: Theme.of(context).textTheme.headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'سعر المقابلة:',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline4,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'ثلاثة آلاف ليرة سورية للدقيقة الواحدة',
                                style: Theme.of(context).textTheme.headline4,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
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

  Widget buildDemandSheet(
      context, double height, double width, String programName) {
    return SizedBox(
      height: height * 0.85,
      child: Column(
        children: [
          Container(
            width: width * 0.3,
            height: 5,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(2)),
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),
          const SizedBox(height: 3),
          Expanded(
            child: Container(
              width: width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                image: DecorationImage(
                  image: AssetImage('assets/img/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Text(
                        programName,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Container(
                            width: width * 0.4,
                            height: width * 0.4,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                  Radius.circular(width * 0.2)),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 4,
                              ),
                              color: Theme.of(context).colorScheme.onBackground,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(width * 0.2),
                              child: Center(
                                child: Image.asset(
                                  "assets/img/radios/1.png",
                                  fit: BoxFit.cover,
                                  height: width * 0.4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'تاريخ المقابلة:',
                                style: Theme.of(context).textTheme.headline2,
                              ),
                              DatePickerWidget(
                                deliveryDay: DateTime.now(),
                                label: '',
                                size: 160,
                                onChanged: (deliveryDay) {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'مدة المقابلة (دقيقة):',
                                style: Theme.of(context).textTheme.headline2,
                              ),
                              CounterWidget(
                                duration: 14,
                                width: 160,
                                increment: () {},
                                decrement: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 0.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'السعر النهائي:',
                                  style: Theme.of(context).textTheme.headline4,
                                ),
                                Helper.getPrice(
                                  300,
                                  context,
                                  style: Theme.of(context).textTheme.headline4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).notes + ':',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline3,
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 5 * 24.0,
                                child: TextField(
                                  style: Theme.of(context).textTheme.headline4,
                                  keyboardType: TextInputType.text,
                                  maxLines: 5,
                                  decoration: InputDecoration(
                                    hintText: "أدخل النص هنا...",
                                    filled: true,
                                    helperStyle: Theme.of(context)
                                        .textTheme
                                        .headline6
                                        ?.merge(
                                          TextStyle(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimaryContainer,
                                          ),
                                        ),
                                  ),
                                  onChanged: (value) {},
                                  textInputAction: TextInputAction.next,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SubmitButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    text: S.of(context).next,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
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
}
