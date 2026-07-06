import 'package:flutter/material.dart';
import 'package:ui_app/screens/cart.dart';
import 'package:ui_app/screens/home.dart';
import 'package:ui_app/screens/profile.dart';

import 'favourite.dart';

class RootScreens extends StatefulWidget {
  const RootScreens({super.key});

  @override
  State<RootScreens> createState() => _RootScreensState();
}

class _RootScreensState extends State<RootScreens> {

  int selectedIndex =0;

  List<Widget> pages = [Home(),Favourite(),Cart(),Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex:selectedIndex,
    onTap:  (index){
          setState(() {
            selectedIndex = index;
          });
    },
selectedItemColor: Colors.red,
type: BottomNavigationBarType.fixed,
items:[
        BottomNavigationBarItem(icon:Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon:Icon(Icons.favorite), label: "favorite"),
        BottomNavigationBarItem(icon:Icon(Icons.shopping_cart), label: "cart"),
        BottomNavigationBarItem(icon:Icon(Icons.person), label: "profile"),
]),
    );
  }}

class HomeScreen {
}
