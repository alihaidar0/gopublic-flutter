import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../widgets/submit_button.dart';
import '../bloc/sign_in_bloc.dart';
import '../bloc/sign_in_password_visibility_bloc.dart';
import 'sign_in_password_input.dart';
import 'sign_in_phone_number_input.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({Key? key}) : super(key: key);

  @override
  _SignInFormState createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _phoneNumberFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _phoneNumberFocusNode.addListener(() {
      if (!_phoneNumberFocusNode.hasFocus) {
        context.read<SignInBloc>().add(SignInPhoneNumberUnfocused());
      }
    });
    _passwordFocusNode.addListener(() {
      if (!_passwordFocusNode.hasFocus) {
        context.read<SignInBloc>().add(SignInPasswordUnfocused());
      }
    });
  }

  @override
  void dispose() {
    _phoneNumberFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: <Widget>[
          SignInPhoneNumberInput(focusNode: _phoneNumberFocusNode),
          const SizedBox(height: 20),
          BlocProvider.value(
            value: SignInPasswordVisibilityBloc(false),
            child: SignInPasswordInput(focusNode: _passwordFocusNode),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed('/forgetPassword');
                },
                child: Text(
                  S.of(context).forgotPassword,
                  style: Theme.of(context).primaryTextTheme.bodyText1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          BlocBuilder<SignInBloc, SignInState>(
            builder: (context, state) {
              return SubmitButton(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/homePage',
                    (Route<dynamic> route) => false,
                  );
                },
                text: S.of(context).login,
              );
            },
          ),
        ],
      ),
    );
  }
}
