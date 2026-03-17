import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../sign_in.dart';

class SignInPhoneNumberInput extends StatelessWidget {
  final FocusNode focusNode;

  const SignInPhoneNumberInput({Key? key, required this.focusNode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignInBloc, SignInState>(
      builder: (context, state) {
        return TextFormField(
          style: Theme.of(context).textTheme.headline4,
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          initialValue: state.phoneNumber.value,
          focusNode: focusNode,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.phone_enabled),
            labelText: S.of(context).phoneNumber,
            errorText: state.phoneNumber.invalid
                ? S.of(context).errorInPhoneNumberInput
                : null,
          ),
          onChanged: (value) {
            context
                .read<SignInBloc>()
                .add(SignInPhoneNumberChanged(phoneNumber: value));
          },
          textInputAction: TextInputAction.done,
        );
      },
    );
  }
}
