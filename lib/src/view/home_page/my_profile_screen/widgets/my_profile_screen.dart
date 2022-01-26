import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../my_profile_screen.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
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
            child: Container(
              padding: const EdgeInsets.only(
                  left: 25.0, top: 20.0, right: 25.0, bottom: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/img/profile.png',
                          fit: BoxFit.cover,
                          height: deviceData.screenHeight * 0.24,
                        ),
                        Text(
                          'عبد الله عبد الله',
                          style: Theme.of(context).primaryTextTheme.headline3,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  BlocProvider.value(
                    value: MyProfileScreenBloc(),
                    child: const MyProfileForm(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
