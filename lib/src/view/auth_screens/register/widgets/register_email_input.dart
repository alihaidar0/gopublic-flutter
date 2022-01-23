import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../register.dart';

class RegisterEmailInput extends StatelessWidget {
  final FocusNode focusNode;

  const RegisterEmailInput({
    Key? key,
    required this.focusNode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      builder: (context, state) {
        return TextFormField(
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            height: 1.4,
          ),
          keyboardType: TextInputType.emailAddress,
          textDirection: TextDirection.ltr,
          initialValue: state.email.value,
          focusNode: focusNode,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.email),
            labelText: S.of(context).email,
            errorText:
                state.email.invalid ? S.of(context).errorInEmailInput : null,
          ),
          onChanged: (value) {
            context
                .read<RegisterBloc>()
                .add(RegisterEmailChanged(email: value));
          },
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}
