// ignore_for_file: prefer_final_fields, prefer_const_literals_to_create_immutables

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:bank_form/util/customDrawer.dart';
import 'package:bank_form/view/dev/underDev.dart';
import 'package:bank_form/view/registration_form/form.dart';
import 'package:flutter/material.dart';

import 'homePage.dart';

class MainLandingPage extends StatefulWidget {
  const MainLandingPage({Key? key}) : super(key: key);

  @override
  State<MainLandingPage> createState() =>
      _MainLandingPageState();
}

class _MainLandingPageState extends State<MainLandingPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>();
  List<BottomNavBarTitle> iconList = [
    BottomNavBarTitle(Icons.home, "Home"),
    BottomNavBarTitle(Icons.call, "Support"),
    BottomNavBarTitle(
        Icons.notifications_active_rounded, "Notification"),
    BottomNavBarTitle(Icons.person, "My Profile"),
  ];
  int _selectedPageIndex = 0;

  void _onTap(int index) {
    setState(() {
      _selectedPageIndex = index;
      // _pageController!
      //     .animateToPage(index, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
    });
  }

  List<Widget> screens = <Widget>[
    HomePage(),
    UnderDevelopment(),
    UnderDevelopment(),
    Builder(builder: (context) {
      return CustomDrawer();
    })
  ];

  @override
  initState() {
    _selectedPageIndex = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      // bottomNavigationBar: btmBar(),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.support),
                label: "Support"),
            BottomNavigationBarItem(
                icon: Icon(Icons.notifications),
                label: "Notification"),
            BottomNavigationBarItem(
                icon: Icon(Icons.person), label: "Person"),
          ],
          type: BottomNavigationBarType.shifting,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.black,
          backgroundColor: Colors.black26,
          iconSize: 24,
          onTap: _onItemTapped,
          elevation: 5),
      body: screens[_selectedIndex],
    );
  }

  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  AnimatedBottomNavigationBar btmBar() {
    return AnimatedBottomNavigationBar.builder(
      itemCount: iconList.length,
      tabBuilder: (int index, bool isActive) {
        final color = isActive
            ? Colors.teal.shade200
            : Colors.brown.shade400;
        return Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(top: 10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(iconList[index].icon, color: color),
              SizedBox(height: 2),
              Text(iconList[index].text,
                  style: TextStyle(color: color))
            ],
          ),
        );
      },
      activeIndex: _selectedPageIndex,
      splashSpeedInMilliseconds: 300,
      notchSmoothness: NotchSmoothness.defaultEdge,
      // // gapLocation: GapLocation.center,
      // leftCornerRadius: 8,
      // rightCornerRadius: 8,
      onTap: _onTap,
    );
  }
}

class BottomNavBarTitle {
  final IconData icon;
  final String text;

  BottomNavBarTitle(this.icon, this.text);
}
