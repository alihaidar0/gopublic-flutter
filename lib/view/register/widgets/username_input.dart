import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../register.dart';

class UsernameInput extends StatelessWidget {
  const UsernameInput({Key? key, required this.focusNode}) : super(key: key);

  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      buildWhen: (previous, current) => previous.username != current.username,
      builder: (context, state) {
        return TextFormField(
          initialValue: state.email.value,
          focusNode: focusNode,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.account_circle_outlined),
            labelText: 'Username',
            helperText: 'e.g. joe',
            errorText: state.email.invalid
                ? 'Please ensure the username entered is valid'
                : null,
            border: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Theme.of(context)
                        .focusColor
                        .withOpacity(0.2))),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Theme.of(context)
                        .focusColor
                        .withOpacity(0.5))),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Theme.of(context)
                        .focusColor
                        .withOpacity(0.2))),
          ),
          keyboardType: TextInputType.emailAddress,
          onChanged: (value) {
            context.read<RegisterBloc>().add(RegisterUsernameChanged(username: value));
          },
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}