import 'package:apk_pln/yanbung/homey.dart';
import 'package:apk_pln/yanbung/profiley.dart';
import 'package:apk_pln/yanbung/riwayaty.dart';
import 'package:flutter/material.dart';

class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  //inisialisasi page
  final List<Widget> page = [
    HomePage(),
    Riwayat(),
    ProfileYanbung(),

  ];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: const Color.fromRGBO(255, 242, 30, 100),
        unselectedItemColor:  Color.fromRGBO(12, 152, 246, 100),
        backgroundColor: Color.fromRGBO(12, 152, 246, 100),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(
              icon: Icon(Icons.note_add_rounded), label: 'Riwayat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_rounded), label: 'Profile')
        ],
      ),
    );
  }
}