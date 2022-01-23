import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../generated/l10n.dart';
import '../verification.dart';

class VerificationCodeInput extends StatelessWidget {
  const VerificationCodeInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationBloc, VerificationState>(
      builder: (context, state) {
        return TextFormField(
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            height: 1.4,
          ),
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock),
            labelText: S.of(context).enterTheVerificationCode,
            hintText: S.of(context).enterTheVerificationCode,
            // errorText: state.password.invalid
            //     ? S.of(context).errorInPasswordInput
            //     : null,
          ),
          onChanged: (value) {},
          textInputAction: TextInputAction.done,
        );
      },
    );
  }
}
