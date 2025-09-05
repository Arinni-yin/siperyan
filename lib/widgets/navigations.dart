
import 'package:apk_pln/security/homes.dart';
import 'package:apk_pln/security/profiles.dart';
import 'package:apk_pln/security/riwayats.dart';
import 'package:flutter/material.dart';

class Navigations extends StatefulWidget {
  const Navigations({super.key});

  @override
  State<Navigations> createState() => _NavigationsState();
}

class _NavigationsState extends State<Navigations> {
   //inisialisasi page
  final List<Widget> page = [
    Homes(),
    Laporan(),
    Profiles(),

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
        unselectedItemColor: Colors.white,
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