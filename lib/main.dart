import 'package:flutter/material.dart';
import 'package:product/pages/home_page.dart';
import 'package:product/pages/product_details.dart';

void main() {
  runApp(const Product());
}

class Product extends StatelessWidget {
  const Product({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomePage()
    );
  }
}