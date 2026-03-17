import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';
import '../../../utils/utils.dart';
import '../../widgets/widgets.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).offers),
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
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
              icon: const Icon(Icons.arrow_forward_ios, size: 20),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.zero,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(height: 1, color: Colors.white),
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
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/img/offers.png',
                        fit: BoxFit.cover,
                        height: 200,
                        width: deviceData.screenWidth,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Text(
                        S.of(context).features,
                        style: Theme.of(context).textTheme.headline3,
                      ),
                    ),
                    Text(
                      'مقاومة للعوامل الجويه الاتربة والعواصف والامطار'
                      '\n'
                      'درجة عالية من الوضوح للفيديوهات المعروضة'
                      '\n'
                      'دقة عالية فى العرض و مشاهدتها من مسافة بعيدة جدا'
                      '\n'
                      '\n'
                      'المميزات المشهورة  لشاشات الليد سكرين'
                      '\n'
                      'اكثر وضوحا'
                      '\n'
                      'تسطيع  الشاشه بث عروض الفيديو '
                      'والتليفزيون والافلام المتحركه ثلاثيه الابعاد والمؤثرات البصريه'
                      ' التى تعتبر اساسيه جدا لجذب الانتباه واثاره الاهتم'
                      '\n'
                      'أكثر تفاعلا'
                      '\n'
                      ' تسطيع الشاشات عرض المعلومات '
                      'التى تخضع  للتحديث بشكل مستمر او بمعدل ثابت مثل الترقيات '
                      'او العروض الخاصه والتحديث المتربطه بجدوال زمنيه والمنتجات'
                      '\n'
                      'اكثر احترافيه وتطورا'
                      '\n'
                      ' تعتبر شاشات الليد اداه ذات تقنيه عاليه تنتشر بسرعه '
                      'كبيره نتيجه قدرتها على تحسين جوده الاعمال التى تناولها .',
                      style: Theme.of(context).primaryTextTheme.headline4,
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: deviceData.screenWidth,
                  height: 45,
                  color: Theme.of(context).hoverColor,
                  child: GestureDetector(
                    child: Center(
                      child: Text(
                        S.of(context).requestTheOfferNow,
                        style: Theme.of(context).primaryTextTheme.headline3,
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
                          Navigator.of(context).pushNamed('/');
                        }
                        if (value == 'secondButton') {
                          // Navigator.of(context).pop();
                        }
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
