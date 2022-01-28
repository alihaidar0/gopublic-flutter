import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../generated/l10n.dart';
import '../home_page.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final GlobalKey<ScaffoldState> homePageScaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<HomePageBloc, HomePageState>(
        builder: (context, homePageState) {
          return Scaffold(
            key: homePageScaffoldKey,
            drawer: const DrawerWidget(),
            appBar: AppBar(
              title: homePageState is HomePageMain
                  ? Image.asset(
                      'assets/img/logo.png',
                      height: 50,
                    )
                  : homePageState is HomePageMyCart
                      ? Text(S.of(context).cart)
                      : homePageState is HomePageMyProfile
                          ? Text(S.of(context).myProfile)
                          : homePageState is HomePageOrders
                              ? Text(S.of(context).orders)
                              : Container(),
              leading: IconButton(
                icon: const Icon(Icons.menu, size: 25),
                onPressed: () {
                  homePageScaffoldKey.currentState?.openDrawer();
                },
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications, size: 25),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/notificationsScreen');
                  },
                ),
                const SizedBox(width: 5),
              ],
              automaticallyImplyLeading: false,
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Visibility(
              visible: MediaQuery.of(context).viewInsets.bottom == 0.0,
              child: Image.asset(
                'assets/img/navigation-bar/middle.png',
                height: 70,
                width: 70,
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: const Color(0xFFFBBB33),
              selectedLabelStyle: const TextStyle(
                fontFamily: 'AwanZaman',
                fontWeight: FontWeight.w700,
                height: 0.3,
              ),
              unselectedLabelStyle: const TextStyle(
                fontFamily: 'AwanZaman',
                fontWeight: FontWeight.w500,
                height: 0.3,
              ),
              selectedItemColor: Colors.black,
              unselectedItemColor: Colors.black,
              selectedFontSize: 12,
              unselectedFontSize: 12,
              currentIndex: context.select(
                (HomePageBloc bloc) => bloc.currentIndex,
              ),
              type: BottomNavigationBarType.fixed,
              onTap: (index) =>
                  context.read<HomePageBloc>().add(PageTapped(index: index)),
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: homePageState is HomePageMain
                      ? Image.asset(
                          'assets/img/navigation-bar/home-selected.png',
                          height: 40,
                        )
                      : Image.asset(
                          'assets/img/navigation-bar/home-unselected.png',
                          height: 40,
                        ),
                  label: S.of(context).main,
                ),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageMyCart
                      ? Image.asset(
                          'assets/img/navigation-bar/my-cart-selected.png',
                          height: 40,
                        )
                      : Image.asset(
                          'assets/img/navigation-bar/my-cart-unselected.png',
                          height: 40,
                        ),
                  label: S.of(context).cart,
                ),
                BottomNavigationBarItem(icon: Container(), label: ''),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageMyProfile
                      ? Image.asset(
                          'assets/img/navigation-bar/my-profile-selected.png',
                          height: 40,
                        )
                      : Image.asset(
                          'assets/img/navigation-bar/my-profile-unselected.png',
                          height: 40,
                        ),
                  label: S.of(context).myProfile,
                ),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageOrders
                      ? Image.asset(
                          'assets/img/navigation-bar/orders-selected.png',
                          height: 40,
                        )
                      : Image.asset(
                          'assets/img/navigation-bar/orders-unselected.png',
                          height: 40,
                        ),
                  label: S.of(context).orders,
                ),
              ],
            ),
            body: homePageState is HomePageMain
                ? const MainScreen()
                : homePageState is HomePageMyCart
                    ? const CartScreen()
                    : homePageState is HomePageMyProfile
                        ? const MyProfileScreen()
                        : homePageState is HomePageOrders
                            ? OrdersScreen()
                            : Container(),

            // _homePageBodyBuilder(context),
          );
        },
      ),
    );
  }
}
