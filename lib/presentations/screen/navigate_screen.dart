import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/constant/responsive_font.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/controller/bottom_nav_controller.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/presentations/screen/cart_screen.dart';
import 'package:my_grocery/presentations/screen/favorite_screen.dart';
import 'package:my_grocery/presentations/screen/home_screen.dart';
import 'package:my_grocery/presentations/screen/profile_screen.dart';
import 'package:my_grocery/presentations/widget/nav_bar_widgets/tab_bar.dart';

class NavigateScreen extends StatefulWidget {

  const NavigateScreen({super.key});

  @override
  State<NavigateScreen> createState() => _NavigateScreenState();
}

class _NavigateScreenState extends State<NavigateScreen> {

  final BottomNavController controller = Get.put(BottomNavController());

  int cartCount = 3;

  final List<Widget> pages = [
    HomeScreen(),
    CartScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    final List<BottomNavigationBarItem> navItems = [
      BottomNavigationBarItem(
        icon: customNavItem(image: home, isSelected: false, context: context),
        activeIcon: customNavItem(context: context, image: home, isSelected: true),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Obx(() {
          final cartController = Get.find<StaticCartController>();
          return Stack(
            clipBehavior: Clip.none,
            children: [
              customNavItem(
                image: cart,
                isSelected: false,
                context: context,
              ),
              if (cartController.cartItems.isNotEmpty)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cartController.cartItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          );
        }),
        activeIcon: customNavItem(
          context: context,
          image: cart,
          isSelected: true,
        ),
        label: 'Cart',
      ),
      BottomNavigationBarItem(
        icon: customNavItem(image: heart, isSelected: false, context: context),
        activeIcon: customNavItem(context: context, image: heart, isSelected: true),
        label: 'Favorite',
      ),
      BottomNavigationBarItem(
        icon: customNavItem(image: user, isSelected: false, context: context),
        activeIcon: customNavItem(context: context, image: user, isSelected: true),
        label: 'Profile',
      ),
    ];

    return Obx(() {
      return Scaffold(
        backgroundColor: GColor.white,
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: GColor.white,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
          selectedItemColor: GColor.green,
          unselectedItemColor: GColor.black,
          selectedLabelStyle: ResponsiveTextStyles.labelNavBarSelected(context),
          unselectedLabelStyle: ResponsiveTextStyles.labelNavBarUnSelected(context),
          type: BottomNavigationBarType.fixed,
          items: navItems,
        ),
      );
    });
  }
}
