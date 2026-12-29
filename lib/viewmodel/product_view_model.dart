
import 'package:material_ui/material_ui.dart';
import '../model/product_model.dart';
import '../repo/product_repo.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepo _productRepo;

  ProductViewModel({required ProductRepo productRepo})
      : _productRepo = productRepo;

  ProductModel? _product;
  ProductModel? get product => _product;

  List<ProductModel> _allProducts = [];
  List<ProductModel> get allProducts => _allProducts;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void setError(String? value) {
    _error = value;
    notifyListeners();
  }

  Future<bool> addProduct(ProductModel model) async {
    setLoading(true);
    setError(null);

    try {
      await _productRepo.addProduct(model);
      await getAllProduct();
      return true;
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> updateProduct(String id, ProductModel model) async {
    setLoading(true);
    setError(null);

    try {
      await _productRepo.editProduct(id, model);
      await getAllProduct();
      return true;
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteProduct(String id) async {
    setLoading(true);
    setError(null);

    try {
      await _productRepo.deleteProduct(id);
      _allProducts.removeWhere((product) => product.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getProductById(String id) async {
    setLoading(true);
    setError(null);

    try {
      _product = await _productRepo.getProductByID(id);
    } catch (e) {
      setError(e.toString());
      _product = null;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllProduct() async {
    try {
      _allProducts = await _productRepo.getAllProduct();
      notifyListeners();
    } catch (e) {
      setError(e.toString());
    }
  }
}
