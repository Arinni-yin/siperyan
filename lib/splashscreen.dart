import 'dart:async';

import 'package:apk_pln/login.dart';
import 'package:apk_pln/widgets/views.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 2),() {
      Navigator.of(context)
      .pushReplacement(MaterialPageRoute(builder: (context)=> Login()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Image.asset('assets/logo.png', width: 121, height: 121,),
          ),
          SizedBox(height: 10,),
          Center(
            child: textView(
              EdgeInsets.zero,
              'SIPERYAN',
              TextAlign.left,
              Color.fromRGBO(12,152, 242, 100),
              FontWeight.bold,
              22.0,
              )
          ),
        ],
      ),
    );
  }
}