import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ecommerce_mobile/features/cart/screens/cart_screen.dart';
import 'package:ecommerce_mobile/features/home/screen/home_screen/home_screen.dart';
import 'package:ecommerce_mobile/features/profil/profil.dart';

import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> screen = [HomeScreen(name: ''), ProfileScreen(), CartScreen()];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColor.primaryColor,
      body: screen[selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: MainColor.whiteColor,
        color: MainColor.primaryColor,
        index: selectedIndex,
        onTap: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          Icon(Icons.home, color: MainColor.whiteColor),
          Icon(Icons.person, color: MainColor.whiteColor),
          Icon(Icons.favorite, color: MainColor.whiteColor),
        ],
      ),
    );
  }
}
