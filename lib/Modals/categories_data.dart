class Category {
  final String title;
  final String image;
  const Category({required this.title, required this.image});
}

final List<Category> categories = [
  Category(title: "Shoes", image: "Images/category1.webp"),
  Category(title: "Beauty", image: "Images/category2.jpeg"),
  // ignore: unnecessary_string_escapes
  Category(title: "women's\Fashion", image: "Images/category3.jpg"),
  Category(title: "Jewelry", image: "Images/category4.jpg"),
  // ignore: unnecessary_string_escapes
  Category(title: "men's\Fashion", image: "Images/category5.jpg"),
];
