import 'package:eco_charging/modules/home_screen/home_screen.dart';
import 'package:eco_charging/modules/login_screen/login_screen.dart';
import 'package:eco_charging/modules/profile_screen/profile_screen.dart';
import 'package:eco_charging/modules/station_screen/station_screen.dart';
import 'package:eco_charging/modules/us_screen/us_screen.dart';
import 'package:flutter/material.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _currentIndex = 0;
  double power = 0.0;

  List<Widget> get screens => [
    HomeScreen(
      onPowerUpdated: (newPower) {
        setState(() {
          power = newPower;
        });
      },
    ),
    StationScreen(power: power),
    UsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => login_screen()),
            );
          },
          icon: const Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
        backgroundColor: Colors.green[700],
        title:
        Image.asset(
          'assets/image/eco.png',
          height: 95,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedFontSize: 15,
        type: BottomNavigationBarType.shifting,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ev_station),
            label: 'Station',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group_rounded),
            label: 'US',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
