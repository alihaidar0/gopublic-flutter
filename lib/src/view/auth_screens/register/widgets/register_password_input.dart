import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../generated/l10n.dart';
import '../register.dart';

class RegisterPasswordInput extends StatelessWidget {
  final FocusNode focusNode;

  const RegisterPasswordInput({Key? key, required this.focusNode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      builder: (context, state) {
        return BlocBuilder<RegisterPasswordVisibilityBloc, bool>(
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
              focusNode: focusNode,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock),
                labelText: S.of(context).password,
                errorText: state.password.invalid
                    ? S.of(context).errorInPasswordInput
                    : null,
                suffixIcon: IconButton(
                  icon: Icon(
                    visibilityState ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    context
                        .read<RegisterPasswordVisibilityBloc>()
                        .add(visibilityState);
                  },
                ),
              ),
              obscureText: visibilityState ? false : true,
              onChanged: (value) {
                context
                    .read<RegisterBloc>()
                    .add(RegisterPasswordChanged(password: value));
              },
              textInputAction: TextInputAction.done,
            );
          },
        );
      },
    );
  }
}
