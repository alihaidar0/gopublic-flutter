import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../my_profile_screen.dart';

class MyProfileNameInput extends StatelessWidget {
  const MyProfileNameInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProfileScreenBloc, MyProfileScreenState>(
      buildWhen: (previous, current) => previous.name != current.name,
      builder: (context, state) {
        return TextFormField(
          style: Theme.of(context).textTheme.headline4,
          keyboardType: TextInputType.text,
          initialValue: state.name.value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.account_circle_outlined),
            labelText: S.of(context).fullName,
            errorText:
                state.name.invalid ? S.of(context).errorInNameInput : null,
          ),
          onChanged: (value) {
            context
                .read<MyProfileScreenBloc>()
                .add(MyProfileNameChanged(name: value));
          },
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}
