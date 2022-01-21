import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../../auth_screens.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
        child: Scaffold(
      resizeToAvoidBottomInset: false,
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
                  child: Image.asset(
                    'assets/img/logo.png',
                    height: deviceData.screenHeight * 0.24,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    S.of(context).enterTheNewPassword,
                    style: Theme.of(context).textTheme.headline2,
                  ),
                ),
                const ResetPasswordInput(),
                const SizedBox(
                  height: 20.0,
                ),
                Center(
                  child: BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
                    buildWhen: (previous, current) =>
                        previous.status != current.status,
                    builder: (context, state) {
                      return SubmitButton(
                        onPressed: state.status.isValidated
                            ? () {
                                Navigator.of(context)
                                    .pushReplacementNamed('/verification');
                              }
                            // : () {
                            // Navigator.of(context).pushReplacementNamed('/verification');
                            // },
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
    ));
  }
}
