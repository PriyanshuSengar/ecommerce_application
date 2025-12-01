import 'package:ecommerce_application/Modals/products_data.dart';
import 'package:ecommerce_application/screens/Home/Widget/category.dart';
import 'package:ecommerce_application/screens/Home/Widget/home_app_bar.dart';
import 'package:ecommerce_application/screens/Home/Widget/image_slider.dart';
import 'package:ecommerce_application/screens/Home/Widget/products_cart.dart';
import 'package:ecommerce_application/screens/Home/Widget/search_bar.dart';
import 'package:flutter/material.dart';

class HomeSceen extends StatefulWidget {
  const HomeSceen({super.key});

  @override
  State<HomeSceen> createState() => _HomeSceenState();
}

class _HomeSceenState extends State<HomeSceen> {
  int currentSlider = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              // for custom appbar
              CustomAppBar(),
              SizedBox(height: 20),
              // for searchbar
              MySearchBar(),
              SizedBox(height: 20),
              ImageSlider(
                currentSlide: currentSlider,
                onChange: (value) {
                  setState(() {
                    currentSlider = value;
                  });
                },
              ),
              SizedBox(height: 20),
              // for category selection
              Categories(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Special For You",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // for shopping items
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.78,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ProductsCart(product: products[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
