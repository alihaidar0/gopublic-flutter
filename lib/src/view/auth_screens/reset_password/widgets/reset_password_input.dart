import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../generated/l10n.dart';
import '../reset_password.dart';

class ResetPasswordInput extends StatelessWidget {
  const ResetPasswordInput ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
      builder: (context, state) {
        return TextFormField(
          keyboardType: TextInputType.visiblePassword,
          textDirection: TextDirection.ltr,
          initialValue: state.password.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock),
            labelText: S.of(context).enterTheNewPassword,
            errorText:
            state.password.invalid ? S.of(context).errorInPasswordInput : null,
          ),
          // obscureText: true,
          onChanged: (value) {
            context
                .read<ResetPasswordBloc>()
                .add(ResetPasswordChanged(password: value));
          },
          textInputAction: TextInputAction.done,
        );
      },
    );
  }
}
