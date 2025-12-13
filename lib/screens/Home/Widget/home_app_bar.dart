import 'package:ecommerce_application/constants.dart';
import 'package:ecommerce_application/screens/Notification/notification_screen.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: kcontentcolor,
    
            padding: const EdgeInsets.all(15),
          ),
          onPressed: () {},
          icon: Icon(Icons.grid_view_outlined),
        ),
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: kcontentcolor,
            padding: const EdgeInsets.all(15),
          ),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>NotificationScreen()));
          },
          icon: Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }
}
