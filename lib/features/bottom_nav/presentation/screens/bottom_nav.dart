import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';
import 'package:scode_test_app/features/home/presentation/screens/home_screen.dart';
import 'package:scode_test_app/features/notification/presentation/screens/notification_screen.dart';
import 'package:scode_test_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:scode_test_app/features/search/presentation/screens/search_screen.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  // Current Index
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Screens
    List<Widget> screens = [
      HomeScreen(),
      SearchScreen(),
      NotificationScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        // no labels
        showUnselectedLabels: false,
        // no labels
        selectedItemColor: Colors.black,
        // optional: active color
        unselectedItemColor: Colors.grey,
        // optional: inactive color
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssetsConstants.homeOutlined,
              color: AppColorConstants.foodCardIconColor,
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              AppAssetsConstants.homeActive,
              color: AppColorConstants.primaryColor,
              width: 24,
              height: 24,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssetsConstants.searchOutlined,
              color: AppColorConstants.foodCardIconColor,
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              AppAssetsConstants.searchActive,
              color: AppColorConstants.primaryColor,
              width: 24,
              height: 24,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssetsConstants.notificationOutlined,
              color: AppColorConstants.foodCardIconColor,
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              color: AppColorConstants.primaryColor,
              AppAssetsConstants.notificationActive,
              width: 24,
              height: 24,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssetsConstants.profileOutlined,
              color: AppColorConstants.foodCardIconColor,
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              color: AppColorConstants.primaryColor,
              AppAssetsConstants.profileActive,
              width: 24,
              height: 24,
            ),
            label: '',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColorConstants.blackColor,
        shape: const CircleBorder(),
        child: SvgPicture.asset(
          AppAssetsConstants.chef,
          color: AppColorConstants.secondaryColor,
          width: 24,
          height: 24,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: IndexedStack(index: _currentIndex, children: screens),
    );
  }
}
