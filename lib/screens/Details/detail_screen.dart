import 'package:ecommerce_application/Modals/products_data.dart';
import 'package:ecommerce_application/constants.dart';
import 'package:ecommerce_application/screens/Details/Widget/addto_cart.dart';
import 'package:ecommerce_application/screens/Details/Widget/description.dart';
import 'package:ecommerce_application/screens/Details/Widget/detail_app_bar.dart';
import 'package:ecommerce_application/screens/Details/Widget/detail_page_image_slider.dart';
import 'package:ecommerce_application/screens/Details/Widget/item_details.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final Product product;
  const DetailScreen({super.key, required this.product});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int currentImage = 0;
  int currentColor = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kcontentcolor,
      // for add to cart , icon and quality
      floatingActionButton: AddtoCart(product: widget.product),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: Column(
          children: [
            // for back button , share and favorite
            DetailAppBar(product: widget.product,),
            // for detail image slider
            DetailPageImageSlider(
              onChange: (index) {
                setState(() {
                  currentImage = index;
                });
              },
              image: widget.product.image,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  width: currentImage == index ? 15 : 8,
                  height: 8,
                  margin: EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color:
                        currentImage == index
                            ? Colors.black
                            : Colors.transparent,
                    border: Border.all(color: Colors.black),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: 100,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // for product name  , price , rating and seller
                  ItemDetails(product: widget.product),
                  const SizedBox(height: 20),
                  Text(
                    "Colors",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: List.generate(
                      widget.product.colors.length,
                      (index) => GestureDetector(
                        onTap: () {
                          setState(() {
                            currentColor = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: Duration(microseconds: 300),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                currentColor == index
                                    ? Colors.white
                                    : widget.product.colors[index],
                            border:
                                currentColor == index
                                    ? Border.all(
                                      color: widget.product.colors[index],
                                    )
                                    : null,
                          ),
                          padding:
                              currentColor == index
                                  ? const EdgeInsets.all(2)
                                  : null,
                          margin: EdgeInsets.only(right: 10),
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: widget.product.colors[index],
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  // for decription
                  Description(description: widget.product.description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
