import 'package:ecommerce_application/screens/Home/nav_bar_screen.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => BottomNavBar()),
            );
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text("Notifications"),
        centerTitle: true,
      ),
      body: Center(child: Text("No Notifications Yet....")),
    );
  }
}
