import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../widgets/submit_button.dart';
import '../bloc/my_profile_screen_bloc.dart';
import 'my_profile_email_input.dart';
import 'my_profile_name_input.dart';
import 'my_profile_phone_number_input.dart';

class MyProfileForm extends StatelessWidget {
  const MyProfileForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: <Widget>[
          const MyProfileNameInput(),
          const SizedBox(height: 20),
          const MyProfileEmailInput(),
          const SizedBox(height: 20),
          const MyProfilePhoneNumberInput(),
          const SizedBox(height: 20),
          BlocBuilder<MyProfileScreenBloc, MyProfileScreenState>(
            builder: (context, state) {
              return SubmitButton(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/homePage',
                    (Route<dynamic> route) => false,
                  );
                },
                text: S.of(context).save,
              );
            },
          ),
        ],
      ),
    );
  }
}
