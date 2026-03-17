import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../register.dart';

class RegisterNameInput extends StatelessWidget {
  final FocusNode focusNode;

  const RegisterNameInput({Key? key, required this.focusNode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      buildWhen: (previous, current) => previous.name != current.name,
      builder: (context, state) {
        return TextFormField(
          keyboardType: TextInputType.text,
          initialValue: state.name.value,
          focusNode: focusNode,
          style: Theme.of(context).textTheme.headline4,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.account_circle_outlined),
            labelText: S.of(context).fullName,
            errorText:
                state.name.invalid ? S.of(context).errorInNameInput : null,
          ),
          onChanged: (value) {
            context.read<RegisterBloc>().add(RegisterNameChanged(name: value));
          },
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}
