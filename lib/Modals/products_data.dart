import 'dart:ui';

import 'package:flutter/material.dart';

// all the details of the product
class Product {
  final String title;
  final String description;
  final String image;
  final String review;
  final String seller;
  final double price;
  final List<Color> colors;
  final String category;
  final double rate;
  int quantity;
  Product({
    required this.title,
    required this.description,
    required this.image,
    required this.review,
    required this.seller,
    required this.price,
    required this.colors,
    required this.category,
    required this.rate,
    required this.quantity,
  });
}

final List<Product> products = [
  Product(
    title: "Wireless HeadPhones",
    description: "earphones with great sound quality",
    image: "Images/earphone.jpg",
    review: "(320 Reviews)",
    seller: "wilium",
    price: 1200,
    colors: [Colors.black, Colors.green, Colors.grey],
    category: "Electronics",
    rate: 4.8,
    quantity: 1,
  ),
  Product(
    title: "Womens Sweator",
    description: "best sweator the seasion",
    image: "Images/womensweator.jpg",
    review: "(32 Reviews)",
    seller: "lily",
    price: 750,
    colors: [Colors.black, Colors.pink, Colors.white],
    category: "Woman Fashion",
    rate: 4.5,
    quantity: 1,
  ),
  Product(
    title: "Smart Watch",
    description: "best in segment",
    image: "Images/smartwatches.jpg",
    review: "(574 Reviews)",
    seller: "thomas",
    price: 1999,
    colors: [Colors.black, Colors.grey, Colors.red],
    category: "Electronics",
    rate: 4.7,
    quantity: 1,
  ),
  Product(
    title: "Mens Jacket",
    description: "best quality",
    image: "Images/mensjacket.jpg",
    review: "(687 Reviews)",
    seller: "Jacket Store",
    price: 1150,
    colors: [Colors.black, Colors.green, Colors.white],
    category: "Mens Fashion",
    rate: 4.9,
    quantity: 1,
  ),
  Product(
    title: "Speaker",
    description: "best quality",
    image: "Images/speaker.jpg",
    review: "(1587 Reviews)",
    seller: "Speaker Store",
    price: 1990,
    colors: [Colors.black, Colors.white],
    category: "Electronics",
    rate: 4.7,
    quantity: 1,
  ),
  Product(
    title: "Shoes",
    description: "best quality",
    image: "Images/shoes.avif",
    review: "(1532 Reviews)",
    seller: "shoes store",
    price: 9990,
    colors: [Colors.black, Colors.green, Colors.white],
    category: "Fashion",
    rate: 4.1,
    quantity: 1,
  ),
  Product(
    title: "Television",
    description: "best quality",
    image: "Images/television.webp",
    review: "(156 Reviews)",
    seller: "electronics store",
    price: 12500,
    colors: [Colors.black, Colors.white],
    category: "electronics",
    rate: 4.8,
    quantity: 1,
  ),
  Product(
    title: "Iphone",
    description: "No Comparision",
    image: "Images/phone.jpg",
    review: "(1760 Reviews)",
    seller: "electronics store",
    price: 25999,
    colors: [Colors.black, Colors.white, Colors.deepOrange],
    category: "electronics",
    rate: 4.5,
    quantity: 1,
  ),
];
