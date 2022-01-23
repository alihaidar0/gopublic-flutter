import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../forget_password.dart';

class ForgetPasswordPhoneNumberInput extends StatelessWidget {
  const ForgetPasswordPhoneNumberInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
      builder: (context, state) {
        return TextFormField(
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            height: 1.4,
          ),
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          // initialValue: state.phoneNumber.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.phone_enabled),
            labelText: S.of(context).enterYourPhoneNumber,
            // errorText: state.phoneNumber.invalid
            //     ? S.of(context).errorInPhoneNumberInput
            //     : null,
          ),
          onChanged: (value) {
            // context
            //     .read<ForgetPasswordBloc>()
            //     .add(SignInPhoneNumberChanged(phoneNumber: value));
          },
          textInputAction: TextInputAction.done,
        );
      },
    );
  }
}
