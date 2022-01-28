import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../view.dart';

class MyProfileEmailInput extends StatelessWidget {
  const MyProfileEmailInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProfileScreenBloc, MyProfileScreenState>(
      builder: (context, state) {
        return TextFormField(
          style: inputTheme,
          keyboardType: TextInputType.emailAddress,
          textDirection: TextDirection.ltr,
          initialValue: state.email.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.email),
            labelText: S.of(context).email,
            errorText:
                state.email.invalid ? S.of(context).errorInEmailInput : null,
          ),
          onChanged: (value) {
            context
                .read<MyProfileScreenBloc>()
                .add(MyProfileEmailChanged(email: value));
          },
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}
