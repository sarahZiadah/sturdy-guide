class ProductModel {
   String image;
   String? name;
   String? description;
   String? brand;
   double? price;
   ProductModel({
    required this.image,
    required this.name,
    required this.description,
    required this.price,
    required this.brand
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      image: json['image'] != null ? json['image'].toString() : '',
      name: json['name']?.toString(),
      description: json['description']?.toString(),
      price: json['price'] != null ? double.tryParse(json['price'].toString()) ?? 0.0 : 0.0,
      brand: json['brand']?.toString(),
    );
  }
}