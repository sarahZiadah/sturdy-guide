import 'package:flutter/material.dart';
import 'package:product/model/product_model.dart';

class ProductContainer extends StatelessWidget {
  ProductContainer(this.image, this.name, this.onTap, this.product );
  final String? name;
  final String? image;
  final ProductModel product;
  final void Function(ProductModel)? onTap;

  @override
  Widget build(BuildContext context) {
    print("image: $image");
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        if (onTap != null) onTap!(product);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
        child: Container(
          height: size.height * 0.12,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 246, 164, 64),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                spreadRadius: 1,
                blurRadius: 7,
                offset: Offset(2, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                child: 
                     Image.network(
                        image!,
                        height: size.height * 0.12,
                        fit: BoxFit.cover,
                      )
                    
              ),

              SizedBox(width: 20),

              Text(
                name!,
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
