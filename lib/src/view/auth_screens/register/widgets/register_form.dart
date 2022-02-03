import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

import '../../../../../generated/l10n.dart';
import '../../../widgets/submit_button.dart';
import '../bloc/register_bloc.dart';
import '../bloc/register_confirm_password_visibility_bloc.dart';
import '../bloc/register_password_visibility_bloc.dart';
import 'register_name_input.dart';
import 'register_email_input.dart';
import 'register_phone_number_input.dart';
import 'register_password_input.dart';
import 'register_confirm_password_input.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({Key? key}) : super(key: key);

  @override
  _RegisterFormState createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _phoneNumberFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameFocusNode.addListener(() {
      if (!_nameFocusNode.hasFocus) {
        context.read<RegisterBloc>().add(RegisterNameUnfocused());
      }
    });
    _emailFocusNode.addListener(() {
      if (!_emailFocusNode.hasFocus) {
        context.read<RegisterBloc>().add(RegisterEmailUnfocused());
      }
    });
    _phoneNumberFocusNode.addListener(() {
      if (!_phoneNumberFocusNode.hasFocus) {
        context.read<RegisterBloc>().add(RegisterPhoneNumberUnfocused());
      }
    });
    _passwordFocusNode.addListener(() {
      if (!_passwordFocusNode.hasFocus) {
        context.read<RegisterBloc>().add(RegisterPasswordUnfocused());
      }
    });
    _confirmPasswordFocusNode.addListener(() {
      if (!_confirmPasswordFocusNode.hasFocus) {
        context.read<RegisterBloc>().add(RegisterConfirmPasswordUnfocused());
      }
    });
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _phoneNumberFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: <Widget>[
          RegisterNameInput(focusNode: _nameFocusNode),
          const SizedBox(height: 20),
          RegisterEmailInput(focusNode: _emailFocusNode),
          const SizedBox(height: 20),
          RegisterPhoneNumberInput(focusNode: _phoneNumberFocusNode),
          const SizedBox(height: 20),
          BlocProvider.value(
            value: RegisterPasswordVisibilityBloc(false),
            child: RegisterPasswordInput(focusNode: _passwordFocusNode),
          ),
          const SizedBox(height: 20),
          BlocProvider.value(
            value: RegisterConfirmPasswordVisibilityBloc(false),
            child: RegisterConfirmPasswordInput(
                focusNode: _confirmPasswordFocusNode),
          ),
          const SizedBox(height: 20),
          BlocBuilder<RegisterBloc, RegisterState>(
            buildWhen: (previous, current) => previous.status != current.status,
            builder: (context, state) {
              return SubmitButton(
                onPressed: state.status.isValidated
                    ? () {
                        Navigator.of(context).pushNamed('/verification');
                      }
                    : () {
                        Navigator.of(context).pushNamed('/verification');
                      },
                text: S.of(context).register,
              );
            },
          ),
        ],
      ),
    );
  }
}
