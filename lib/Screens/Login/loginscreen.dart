import 'package:flutter/material.dart';
import 'package:whatsapp1/Screens/Login/varificationscreen.dart';

import '../../Widgets/uihelper.dart';


class Loginscreen extends StatefulWidget {
  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController phoneController = TextEditingController();
  String SelectedCountry = "India";

  List<String> countries = [
    "India",
    "America",
    "Africa",
    "Japan",
    "Italy",
    "Germany",
  ];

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
                text: "Enter your phone number",
                height: 20,
                color: Color(0XFF00A884),
                fontweight: FontWeight.bold),
            SizedBox(
              height: 30,
            ),
            UiHelper.CustomText(
                text: "WhatsApp will need to verify your phone", height: 16),
            UiHelper.CustomText(
                text: "number. Carrier charges may apply.", height: 16),
            UiHelper.CustomText(
                text: " What’s my number?",
                height: 16,
                color: Color(0XFF00A884)),
            SizedBox(
              height: 50,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 60, right: 50),
              child: DropdownButtonFormField(
                items: countries.map((String country) {
                  return DropdownMenuItem(
                    child: Text(country),
                    value: country,
                  );
                }).toList(),
                onChanged: (newvalue) {
                  setState(() {
                    SelectedCountry = newvalue!;
                  });
                },
                value: SelectedCountry,
                decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0XFF00A884)),
                    )),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 60, right: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 50,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0XFF00A884))),
                          hintText: "+91"),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: phoneController,
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0XFF00A884))),
                        ),
                      ))
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(
          callback: () {
            login(phoneController.text);
          },
          buttonname: "Next"),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  login(String phoneNumber) {
    if (phoneNumber == "") {
      return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Enter phone numbebr"),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Varificationscreen(phonenumber: phoneNumber,),
          ));
    }
  }
}
