import 'package:flutter/material.dart';
import 'package:whatsapp1/HomeScreen/callsscreen.dart';
import 'package:whatsapp1/HomeScreen/camerascreen.dart';
import 'package:whatsapp1/HomeScreen/chatsscreen.dart';
import 'package:whatsapp1/HomeScreen/statusscreen.dart';
import 'package:whatsapp1/Widgets/uihelper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          bottom: TabBar(tabs: [
            Tab(
              icon: Icon(Icons.camera_alt),
            ),
            Tab(
              text: "CHATS",
            ),
            Tab(
              text: "STATUS",
            ),
            Tab(
              text: "CALLS",
            ),
          ],indicatorColor: Colors.white,),
          toolbarHeight: 125,
          title: UiHelper.CustomText(
              text: "WhatsApp",
              height: 25,
              color: Colors.white,
              fontweight: FontWeight.bold),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 25),
              child: IconButton(
                  onPressed: () {},
                  icon: Image.asset("assets/images/Search.png")),
            )
          ],
        ),
        body: TabBarView(children: [
          CameraScreen(),
          ChatsScreen(),
          StatusScreen(),
          CallsScreen()
        ]),
      ),
    );
  }
}
