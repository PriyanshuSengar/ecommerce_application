import 'package:ecommerce_application/constants.dart';
import 'package:ecommerce_application/screens/Home/nav_bar_screen.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kcontentcolor,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => BottomNavBar()),
            );
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text("No Notifications Yet....", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
