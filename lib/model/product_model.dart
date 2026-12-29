
class ProductModel {
  String id;
  String name;
  double price;
  String desc;
  String? image;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'desc': desc,
      'image': image,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      price: (map['price'] as num).toDouble(),
      desc: map['desc']?.toString() ?? '',
      image: map['image'] as String?,
    );
  }
}
