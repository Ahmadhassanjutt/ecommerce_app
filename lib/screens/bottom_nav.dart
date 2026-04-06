import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/screens/order_screen.dart';
import 'package:ecommerce_app/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  late List<Widget> pages;

  late HomeScreen homeScreen;
  late OrderScreen orderScreen;
  late ProfileScreen profileScreen;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    homeScreen = HomeScreen();
    orderScreen = OrderScreen();
    profileScreen = ProfileScreen();
    pages = [homeScreen, orderScreen, profileScreen];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
          backgroundColor: Color(0xfff2f2f2),
          color: Colors.black,
          animationDuration: Duration(milliseconds: 300),
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        items: [
          const Icon(Icons.home, size: 30, color: Colors.white,),
          const Icon(Icons.shopping_cart, size: 30, color: Colors.white,),
          const Icon(Icons.person, size: 30, color: Colors.white,),

      ],),
      body: pages[currentIndex],
    );
  }
}
