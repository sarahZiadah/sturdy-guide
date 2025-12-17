import 'package:flutter/material.dart';
import 'package:product/model/product_model.dart';

class ProductDetails extends StatelessWidget {
  final ProductModel product;
  ProductDetails({required this.product});
  static final String id = "product details";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFF4D9),
      appBar: AppBar(
        backgroundColor: Color(0xffFFF4D9),
        title: Text(product.name!),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            (product.image.toLowerCase().startsWith('http'))
                ? Image.network(product.image)
                : Image.asset(product.image),
            Text("description: ${product.description!}"),
            Text("Brand: ${product.brand.toString()}"),
            Text("price: ${product.price.toString()}"),
          ],
        ),
      )
    );
  }
}