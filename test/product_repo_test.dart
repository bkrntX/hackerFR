import 'package:my_first_app/model/product_model.dart';
import 'package:my_first_app/repo/product_repo_impl.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late ProductRepoImpl repo;

  // Creates a fresh database before each test.
  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    repo = ProductRepoImpl(db: fakeFirestore);
  });

  group('Product Repository Tests', () {
    test('Add product', () async {
      final product = ProductModel(
        id: '',
        name: 'Shoes',
        price: 50,
        desc: 'Running shoes',
      );

      await repo.addProduct(product);

      expect(product.id, isNotEmpty);

      final saved = await fakeFirestore
          .collection('products')
          .get();

      expect(saved.docs.length, 1);
      expect(saved.docs.first['name'], 'Shoes');
    });

    test('Get all products', () async {
      await repo.addProduct(
        ProductModel(
          id: '',
          name: 'Shoes',
          price: 50,
          desc: '',
        ),
      );

      await repo.addProduct(
        ProductModel(
          id: '',
          name: 'Hat',
          price: 10,
          desc: '',
        ),
      );

      final products = await repo.getAllProduct();

      expect(products.length, 2);
      expect(
        products.map((p) => p.name),
        containsAll(['Shoes', 'Hat']),
      );
    });

    test('Get products from empty database', () async {
      final products = await repo.getAllProduct();

      expect(products, isEmpty);
    });

    test('Get product by ID', () async {
      final product = ProductModel(
        id: '',
        name: 'Bag',
        price: 99,
        desc: '',
      );

      await repo.addProduct(product);

      final result = await repo.getProductByID(product.id);

      expect(result.name, 'Bag');
      expect(result.price, 99);
      expect(result.id, product.id);
    });

    test('Get product with invalid ID', () async {
      await expectLater(
        repo.getProductByID('invalid-id'),
        throwsException,
      );
    });

    test('Edit product', () async {
      final product = ProductModel(
        id: '',
        name: 'Shoes',
        price: 50,
        desc: '',
      );

      await repo.addProduct(product);

      product.name = 'Running Shoes';
      product.price = 75;

      await repo.editProduct(product.id, product);

      final result = await repo.getProductByID(product.id);

      expect(result.name, 'Running Shoes');
      expect(result.price, 75);
    });

    test('Delete product', () async {
      final product = ProductModel(
        id: '',
        name: 'Shoes',
        price: 50,
        desc: '',
      );

      await repo.addProduct(product);
      await repo.deleteProduct(product.id);

      final products = await repo.getAllProduct();

      expect(products, isEmpty);
    });
  });
}