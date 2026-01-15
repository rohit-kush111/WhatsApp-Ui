import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../OnBoarding/onboardingscreen.dart';
import '../Widgets/uihelper.dart';

class Splacescreen extends StatefulWidget {
  const Splacescreen({super.key});

  @override
  State<Splacescreen> createState() => _SplacescreenState();
}

class _SplacescreenState extends State<Splacescreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OnBoardingScreen(),));
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/whatsapp 1.png"),
            SizedBox(height: 20,),
            UiHelper.CustomText(text: "WhatsApp", height: 18,fontweight: FontWeight.bold,color: Colors.black)
          ],
        ),
      ),
    );
  }
}
