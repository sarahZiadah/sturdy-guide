import 'package:flutter/material.dart';
import 'package:product/model/product_model.dart';
import 'package:product/pages/product_details.dart';
import 'package:product/widget/product_container.dart';
import 'package:product/service/product_service.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  List<ProductModel> products = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  void loadProducts() async {
    try {
      products = await ProductService().getProducts();
    } catch (e) {
      error = e.toString();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFF4D9),
      appBar: AppBar(
        titleSpacing: 0.0,
        title: Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 30),
          child: Text(
            "Shopping",
            style: TextStyle(color: Color(0xff49332A), fontSize: 30),
          ),
        ),
        backgroundColor: Color(0xffFFF4D9),
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: buildBody(context),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    if (error != null) {
      return Center(child: Text("Error: $error"));
    }
    
    if (products.isEmpty) {
      return Center(child: Text("No products available"));
    }

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return ProductContainer(
          p.image,
          p.name,
          (product) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetails(product: p),
              ),
            );
          },
          p,
        );
      },
    );
  }
}
