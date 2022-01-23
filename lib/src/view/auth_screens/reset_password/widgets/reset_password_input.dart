import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../generated/l10n.dart';
import '../reset_password.dart';

class ResetPasswordInput extends StatelessWidget {
  const ResetPasswordInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
      builder: (context, state) {
        return BlocBuilder<ResetPasswordVisibilityBloc, bool>(
          builder: (context, visibilityState) {
            return TextFormField(
              style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1.4,
              ),
              keyboardType: TextInputType.visiblePassword,
              textDirection: TextDirection.ltr,
              initialValue: state.password.value,
              decoration: InputDecoration(
                helperText: S.of(context).errorInPasswordInput,
                prefixIcon: const Icon(Icons.lock),
                labelText: S.of(context).enterTheNewPassword,
                errorText: state.password.invalid
                    ? S.of(context).errorInPasswordInput
                    : null,
                suffixIcon: IconButton(
                  icon: Icon(
                    visibilityState ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    context
                        .read<ResetPasswordVisibilityBloc>()
                        .add(visibilityState);
                  },
                ),
              ),
              obscureText: visibilityState ? false : true,
              onChanged: (value) {
                context
                    .read<ResetPasswordBloc>()
                    .add(ResetPasswordChanged(password: value));
              },
              textInputAction: TextInputAction.done,
            );
          },
        );
      },
    );
  }
}
