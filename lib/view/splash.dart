import 'package:bank_form/util/shared_pref.dart';
import 'package:bank_form/view/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'dashboard/mainLandingPage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  initState() {
    navigateToNext();
    super.initState();
  }

  navigateToNext() {
    Future.delayed(Duration(seconds: 3), () {
      if (GetStorage().read(SharePref.token) != null) {
        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => MainLandingPage()), (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Image.asset('assets/logo.png', height: 250, width: 250)],
        ),
      ),
    );
  }
}
