import 'package:ecommerce_application/screens/Cart/cart_screen.dart';
import 'package:ecommerce_application/screens/Home/home_screen.dart';
import 'package:ecommerce_application/screens/Favorite/favorite_screen.dart';
import 'package:ecommerce_application/screens/Profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_application/constants.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int cuttentindex = 2;
  List screens = [
    Scaffold(),
    FavoriteScreen(),
    HomeSceen(),
    CartScreen(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            cuttentindex = 2;
          });
        },
        shape: const CircleBorder(),
        backgroundColor: kprimarycolor,
        child: const Icon(Icons.home_outlined, size: 35, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        elevation: 1,
        height: 60,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  cuttentindex = 0;
                });
              },
              icon: Icon(
                Icons.grid_view_outlined,
                size: 30,
                color: cuttentindex == 0 ? kprimarycolor : Colors.grey.shade400,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  cuttentindex = 1;
                });
              },
              icon: Icon(
                Icons.favorite_border,
                size: 30,
                color: cuttentindex == 1 ? kprimarycolor : Colors.grey.shade400,
              ),
            ),
            const SizedBox(width: 15),
            IconButton(
              onPressed: () {
                setState(() {
                  cuttentindex = 3;
                });
              },
              icon: Icon(
                Icons.shopping_bag_outlined,
                size: 30,
                color: cuttentindex == 3 ? kprimarycolor : Colors.grey.shade400,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  cuttentindex = 4;
                });
              },
              icon: Icon(
                Icons.person,
                size: 30,
                color: cuttentindex == 4 ? kprimarycolor : Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
      body: screens[cuttentindex],
    );
  }
}
