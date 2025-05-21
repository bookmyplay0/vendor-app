import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/main_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  int vendorId = -1;
  checkID() async {
    vendorId=await UserSimplePreference.getVendorId();
  }

  @override
  void initState() {
    checkID();
    super.initState();
    Timer(Duration(seconds: 3),
            ()=>Navigator.pushReplacement(context,
            MaterialPageRoute(builder:
                (context) => (vendorId == -1) ? const LoginPage() : const MainPage()
            )
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark),
        ),
        backgroundColor: Colors.white,
        body: Center(
          child: Text("Futsal Vendor",style: TextStyle(color: primaryOrange,fontWeight: FontWeight.bold,fontSize: 25)),
        )
    );
  }
}
