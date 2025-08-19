class ProductModel {
  final int id;
  final String name;
  final String photo;
  final double price;
  final double rating;
  final String uom;
  final int favoriteCount;

  ProductModel({
    required this.id,
    required this.name,
    required this.photo,
    required this.price,
    required this.rating,
    required this.uom,
    required this.favoriteCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      photo: json['photo'],
      price: json['price'],
      rating: json['rating'],
      uom: json['uom'],
      favoriteCount: json['favoriteCount'],
    );
  }
}
