import 'package:flutter/material.dart';
import 'package:gopublic/src/view/home_page/home_screen/widgets/home_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Scaffold(
        body: HomeScreen(),
      ),
    );
  }
}
