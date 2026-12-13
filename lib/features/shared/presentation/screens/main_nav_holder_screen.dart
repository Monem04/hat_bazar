import 'package:flutter/material.dart';
import 'package:hat_bazar/app/app_colors.dart';
import 'package:hat_bazar/features/shared/presentation/provider/main_nav_provider.dart';
import 'package:provider/provider.dart';

class MainNavHolderScreen extends StatefulWidget {
  const MainNavHolderScreen({super.key});

  static const String name = '/main-nav-holder';

  @override
  State<MainNavHolderScreen> createState() => _MainNavHolderScreenState();
}

class _MainNavHolderScreenState extends State<MainNavHolderScreen> {

  final List<Widget> _screen = [
    SizedBox(),
    SizedBox(),
    SizedBox(),
    SizedBox(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<MianNavProvider>(
      builder: (context, mainNavProvider, _) {
        return Scaffold(
          body: _screen[mainNavProvider.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
              selectedItemColor: AppColors.themeColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              onTap: mainNavProvider.setIndex,
              currentIndex: mainNavProvider.selectedIndex,
              items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_customize),label: 'Categories'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_outline),label: 'WishList')
          ]),
        );
      }
    );
  }
}

