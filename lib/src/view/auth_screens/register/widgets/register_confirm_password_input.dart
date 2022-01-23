import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../generated/l10n.dart';
import '../register.dart';

class RegisterConfirmPasswordInput extends StatelessWidget {
  final FocusNode focusNode;

  const RegisterConfirmPasswordInput({Key? key, required this.focusNode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      builder: (context, state) {
        return BlocBuilder<RegisterConfirmPasswordVisibilityBloc, bool>(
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
              initialValue: state.confirmPassword.value,
              focusNode: focusNode,
              decoration: InputDecoration(
                labelStyle: const TextStyle(
                  fontFamily: 'AwanZaman',
                  fontSize: 20.0,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.2,
                ),
                prefixIcon: const Icon(Icons.lock),
                labelText: S.of(context).confirmPassword,
                errorText: state.confirmPassword.invalid
                    ? S.of(context).errorInConfirmPasswordInput
                    : null,
                suffixIcon: IconButton(
                  icon: Icon(
                    visibilityState ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    context
                        .read<RegisterConfirmPasswordVisibilityBloc>()
                        .add(visibilityState);
                  },
                ),
              ),
              obscureText: visibilityState ? false : true,
              onChanged: (value) {
                context.read<RegisterBloc>().add(
                    RegisterConfirmPasswordChanged(confirmPassword: value));
              },
              textInputAction: TextInputAction.done,
            );
          },
        );
      },
    );
  }
}
