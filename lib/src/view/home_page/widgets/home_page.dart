import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/l10n.dart';
import '../bloc/home_page_bloc.dart';
import '../cart_screen/widgets/cart_screen.dart';
import '../main_screen/widgets/main_screen.dart';
import '../my_profile_screen/widgets/my_profile_screen.dart';
import '../orders_screen/widgets/orders_screen.dart';
import 'drawer_widget.dart';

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
                  ? SvgPicture.asset(
                      'assets/img/logo.svg',
                      height: 40,
                    )
                  : homePageState is HomePageMyCart
                      ? Text(S.of(context).cart)
                      : homePageState is HomePageMyProfile
                          ? Text(S.of(context).myProfile)
                          : homePageState is HomePageOrders
                              ? Text(S.of(context).orders)
                              : Container(),
              leading: IconButton(
                icon: const Icon(Icons.menu, size: 23),
                onPressed: () {
                  homePageScaffoldKey.currentState?.openDrawer();
                },
              ),
              actions: [
                IconButton(
                  icon: SvgPicture.asset(
                    'assets/img/notifications.svg',
                    height: 20,
                  ),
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
              child: SvgPicture.asset(
                'assets/icons/navigation-bar/middle.svg',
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
                      ? Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white,
                                spreadRadius: -8.0,
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/home.svg',
                            height: 23,
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/home.svg',
                            height: 23,
                          ),
                        ),
                  label: S.of(context).main,
                ),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageMyCart
                      ? Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white,
                                spreadRadius: -8.0,
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/my-cart.svg',
                            height: 23,
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/my-cart.svg',
                            height: 23,
                          ),
                        ),
                  label: S.of(context).cart,
                ),
                BottomNavigationBarItem(icon: Container(), label: ''),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageMyProfile
                      ? Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white,
                                spreadRadius: -8.0,
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/my-profile.svg',
                            height: 23,
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/my-profile.svg',
                            height: 23,
                          ),
                        ),
                  label: S.of(context).myProfile,
                ),
                BottomNavigationBarItem(
                  icon: homePageState is HomePageOrders
                      ? Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white,
                                spreadRadius: -8.0,
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/orders.svg',
                            height: 23,
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SvgPicture.asset(
                            'assets/icons/navigation-bar/orders.svg',
                            height: 23,
                          ),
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
