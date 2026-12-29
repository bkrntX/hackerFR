import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_first_app/model/product_model.dart';
import 'package:my_first_app/repo/product_repo.dart';

class ProductRepoImpl implements ProductRepo {
  final FirebaseFirestore firestore;

  // Uses real Firebase unless a test database is provided.
  ProductRepoImpl({FirebaseFirestore? db})
      : firestore = db ?? FirebaseFirestore.instance;

  late final CollectionReference<Map<String, dynamic>> collection =
  firestore.collection("products");

  @override
  Future<void> addProduct(ProductModel model) async {
    final id = collection.doc().id;
    model.id = id;

    await collection.doc(id).set(model.toMap());
  }

  @override
  Future<List<ProductModel>> getAllProduct() async {
    final res = await collection.get();
    final List<ProductModel> allProducts = [];

    for (int i = 0; i < res.docs.length; i++) {
      final data = res.docs[i].data();
      data['id'] = res.docs[i].id;

      allProducts.add(ProductModel.fromMap(data));
    }

    return allProducts;
  }

  @override
  Future<ProductModel> getProductByID(String id) async {
    final res = await collection.doc(id).get();
    final product = res.data();

    if (product == null) {
      throw Exception("Product not found");
    }

    product['id'] = res.id;

    return ProductModel.fromMap(product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await collection.doc(id).delete();
  }

  @override
  Future<void> editProduct(String id, ProductModel model) async {
    model.id = id;
    await collection.doc(id).update(model.toMap());
  }
}