import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../generated/l10n.dart';
import '../home_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Image.asset(
          'assets/img/navigation-bar/middle.png',
        ),
        bottomNavigationBar: BlocBuilder<HomePageBloc, HomePageState>(
          builder: (context, state) {
            return BottomNavigationBar(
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
                  icon: state is HomePageMain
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
                  icon: state is HomePageMyCart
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
                  icon: state is HomePageMyProfile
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
                  icon: state is HomePageOrders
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
            );
          },
        ),
        body: _homePageBodyBuilder(context),
      ),
    );
  }

  Widget _homePageBodyBuilder(BuildContext context) {
    return BlocBuilder<HomePageBloc, HomePageState>(
      builder: (context, state) {
        if (state is HomePageMain) {
          return const MainScreen();
        } else if (state is HomePageMyCart) {
          return const CartScreen();
        } else if (state is HomePageMyProfile) {
          return const MyProfileScreen();
        } else if (state is HomePageOrders) {
          return const OrdersScreen();
        }
        return Container();
      },
    );
  }
}
