import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mp3_palyer_app/screens/home_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  void initState() {
    super.initState();

    Timer(Duration(seconds: 7), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()), // استبدلي بـ صفحتك
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe0dfe0),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/splash.png'),
            fit: BoxFit.contain,
          ),
        ),

        //       child:
        //  Image.asset(
        //          'assets/images/splash.png',
        //           ),
        // Container(
        //   margin: EdgeInsets.only(top: screenHieght(5)),
        //   height: screenWidth(5),
        //   child: SpinKitThreeBounce(color: AppColors.mainOrangeColor),
        // ),
      ),
    );
  }
}
