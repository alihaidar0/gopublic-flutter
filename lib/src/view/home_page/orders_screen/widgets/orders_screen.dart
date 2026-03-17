import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';
import '../orders_screen.dart';

class OrdersScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  OrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        resizeToAvoidBottomInset: false,
        body: Container(
          height: deviceData.screenHeight,
          width: deviceData.screenWidth,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/img/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: DefaultTabController(
            length: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 10),
                SizedBox(
                  height: 50,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Theme.of(context).hoverColor),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: TabBar(
                          indicator: BoxDecoration(
                            color: Theme.of(context).hoverColor,
                          ),
                          tabs: [
                            Center(
                              child: Text(
                                S.of(context).currentOrders,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline3,
                              ),
                            ),
                            Center(
                              child: Text(
                                S.of(context).oldOrders,
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .headline3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Expanded(
                  child: TabBarView(children: [
                    CurrentOrdersWidget(),
                    OldOrdersWidget(),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
