import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../my_profile_screen.dart';

class MyProfilePhoneNumberInput extends StatelessWidget {
  const MyProfilePhoneNumberInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProfileScreenBloc, MyProfileScreenState>(
      builder: (context, state) {
        return TextFormField(
          style: Theme.of(context).textTheme.headline4,
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          initialValue: state.phoneNumber.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.phone_enabled),
            labelText: S.of(context).phoneNumber,
            errorText: state.phoneNumber.invalid
                ? S.of(context).errorInPhoneNumberInput
                : null,
          ),
          onChanged: (value) {
            context
                .read<MyProfileScreenBloc>()
                .add(MyProfilePhoneNumberChanged(phoneNumber: value));
          },
          textInputAction: TextInputAction.done,
        );
      },
    );
  }
}
