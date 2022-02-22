import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/device_config.dart';
import '../../../widgets/submit_button.dart';
import '../bloc/reset_password_bloc.dart';
import '../bloc/reset_password_visibility_bloc.dart';
import 'reset_password_input.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 20),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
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
            padding: const EdgeInsets.only(
                left: 25.0, top: 20.0, right: 25.0, bottom: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(
                  child: SvgPicture.asset(
                    'assets/img/logo.svg',
                    height: 100,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 40, bottom: 10),
                  child: Text(
                    S.of(context).enterTheNewPassword,
                    style: Theme.of(context).textTheme.headline2,
                  ),
                ),
                BlocProvider.value(
                  value: ResetPasswordVisibilityBloc(false),
                  child: const ResetPasswordInput(),
                ),
                const SizedBox(height: 20.0),
                Center(
                  child: BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
                    buildWhen: (previous, current) =>
                        previous.status != current.status,
                    builder: (context, state) {
                      return SubmitButton(
                        onPressed: state.status.isValidated
                            ? () {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  '/homePage',
                                  (Route<dynamic> route) => false,
                                );
                              }
                            : null,
                        text: S.of(context).confirmPassword,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
