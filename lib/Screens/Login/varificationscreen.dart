import 'package:flutter/material.dart';
import 'package:whatsapp1/Screens/Profie/profilescreen.dart';

import '../../Widgets/uihelper.dart';
import 'loginscreen.dart';

class Varificationscreen extends StatefulWidget {
  final String phonenumber;
  Varificationscreen({required this.phonenumber});

  @override
  _VarificationscreenState createState() => _VarificationscreenState();
}

class _VarificationscreenState extends State<Varificationscreen> {
  late final TextEditingController Vcontroller1;
  late final TextEditingController Vcontroller2;
  late final TextEditingController Vcontroller3;
  late final TextEditingController Vcontroller4;
  late final TextEditingController Vcontroller5;
  late final TextEditingController Vcontroller6;

  @override
  void initState() {
    super.initState();
    Vcontroller1 = TextEditingController();
    Vcontroller2 = TextEditingController();
    Vcontroller3 = TextEditingController();
    Vcontroller4 = TextEditingController();
    Vcontroller5 = TextEditingController();
    Vcontroller6 = TextEditingController();
  }

  @override
  void dispose() {
    Vcontroller1.dispose();
    Vcontroller2.dispose();
    Vcontroller3.dispose();
    Vcontroller4.dispose();
    Vcontroller5.dispose();
    Vcontroller6.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 80,
            ),
            UiHelper.CustomText(
                text: "Verifying your number",
                height: 20,
                color: Color(0XFF00A884),
                fontweight: FontWeight.bold),
            SizedBox(
              height: 40,
            ),
            UiHelper.CustomText(
                text: "You’ve tried to register +91${widget.phonenumber}",
                height: 16),
            UiHelper.CustomText(
                text: "recently. Wait before requesting an sms or a call.",
                height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.CustomText(text: "with your code.", height: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Loginscreen(),
                        ));
                  },
                  child: UiHelper.CustomText(
                      text: " Wrong number?",
                      height: 16,
                      color: Color(0XFF00A884)),
                )
              ],
            ),
            SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                UiHelper.Customcontainers(Vcontroller1),
                UiHelper.Customcontainers(Vcontroller2),
                UiHelper.Customcontainers(Vcontroller3),
                UiHelper.Customcontainers(Vcontroller4),
                UiHelper.Customcontainers(Vcontroller5),
                UiHelper.Customcontainers(Vcontroller6),
              ],
            ),
            SizedBox(
              height: 40,
            ),
            UiHelper.CustomText(
                text: "Didn’t receive code?",
                height: 16,
                color: Color(0XFF00A884)),
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(
          callback: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(),
                ));
          },
          buttonname: "Next"),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
