
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../model/product_model.dart';
import '../viewmodel/product_view_model.dart';
import '../viewmodel/image_view_model.dart';

class AddProductScreen extends StatefulWidget {
  final String? productId;

  const AddProductScreen({super.key, this.productId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  final picker = ImagePicker();

  File? _pickedImage;

  bool get isEditing => widget.productId != null;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final imageVm = context.read<ImageViewModel>();

      if (isEditing) {
        await context
            .read<ProductViewModel>()
            .getProductById(widget.productId!);

        if (!mounted) return;

        final product = context.read<ProductViewModel>().product;

        if (product != null) {
          nameController.text = product.name;
          priceController.text = product.price.toString();
          descController.text = product.desc;

          imageVm.setImageUrl(product.image);
        }
      } else {
        imageVm.setImageUrl(null);
      }
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked == null) return;

    setState(() {
      _pickedImage = File(picked.path);
    });

    await context.read<ImageViewModel>().uploadImage(picked.path);

    if (!mounted) return;

    final imageVm = context.read<ImageViewModel>();

    if (imageVm.error != null) {
      Fluttertoast.showToast(msg: imageVm.error!);
    }
  }

  Widget _buildImagePreview(ImageViewModel imageVm) {
    if (imageVm.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_pickedImage != null) {
      return Image.file(
        _pickedImage!,
        fit: BoxFit.cover,
      );
    }

    if (imageVm.imageUrl != null &&
        imageVm.imageUrl!.isNotEmpty) {
      return Image.network(
        imageVm.imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.error);
        },
      );
    }

    return Image.asset(
      "assets/images/placeholder.jpg",
      fit: BoxFit.cover,
    );
  }

  Future<void> _saveProduct() async {
    final vm = context.read<ProductViewModel>();
    final imageVm = context.read<ImageViewModel>();

    if (nameController.text.trim().isEmpty ||
        priceController.text.trim().isEmpty ||
        descController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: "Please fill all fields",
      );
      return;
    }

    if (imageVm.loading) {
      Fluttertoast.showToast(
        msg: "Please wait, image is uploading",
      );
      return;
    }

    final price = double.tryParse(priceController.text.trim());

    if (price == null || price < 0) {
      Fluttertoast.showToast(
        msg: "Enter a valid product price",
      );
      return;
    }

    final model = ProductModel(
      id: widget.productId ?? "",
      name: nameController.text.trim(),
      price: price,
      desc: descController.text.trim(),
      image: imageVm.imageUrl,
    );

    bool success;

    if (isEditing) {
      success = await vm.updateProduct(
        widget.productId!,
        model,
      );
    } else {
      success = await vm.addProduct(model);
    }

    if (!mounted) return;

    if (success) {
      Fluttertoast.showToast(
        msg: isEditing
            ? "Product updated successfully"
            : "Product added successfully",
      );

      Navigator.pop(context);
    } else {
      Fluttertoast.showToast(
        msg: vm.error ?? "Something went wrong",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    final imageVm = context.watch<ImageViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? "Edit Product" : "Add Product",
        ),
      ),
      body: vm.loading && isEditing && vm.product == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: imageVm.loading ? null : _pickImage,
              child: Container(
                height: 150,
                width: 150,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _buildImagePreview(imageVm),
              ),
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: nameController,
              decoration: _inputDecoration(
                "Enter product name",
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _inputDecoration(
                "Enter product price",
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: descController,
              maxLines: 3,
              decoration: _inputDecoration(
                "Enter product description",
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: vm.loading || imageVm.loading
                    ? null
                    : _saveProduct,
                child: vm.loading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : Text(
                  isEditing
                      ? "Update Product"
                      : "Add Product",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          width: 1,
          color: Colors.transparent,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          width: 1,
          color: Colors.blue,
        ),
      ),
      filled: true,
      fillColor: Colors.grey.shade200,
    );
  }
}
