
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../viewmodel/product_view_model.dart';
import '../widgets/loading_shimmer.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List fruits = [
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProduct();
    });
  }

  Future<void> _editProduct(String id) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddProductScreen(
          productId: id,
        ),
      ),
    );

    if (!mounted) return;

    await context.read<ProductViewModel>().getAllProduct();
  }

  Future<void> _deleteProduct(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Product"),
          content: const Text(
            "Are you sure you want to delete this product?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    final success = await context
        .read<ProductViewModel>()
        .deleteProduct(id);

    if (!mounted) return;

    Fluttertoast.showToast(
      msg: success
          ? "Product deleted successfully"
          : context.read<ProductViewModel>().error ??
          "Unable to delete product",
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: fruits.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          "assets/images/apple.png",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(fruits[index]),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "All Products",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          if (vm.loading)
            const LoadingShimmer()
          else if (vm.allProducts.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Text("No products available"),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: vm.allProducts.length,
              itemBuilder: (context, index) {
                final product = vm.allProducts[index];

                return Slidable(
                  key: ValueKey(product.id),

                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        flex: 2,
                        onPressed: (_) {
                          _editProduct(product.id);
                        },
                        backgroundColor: const Color(0xFF7BC043),
                        foregroundColor: Colors.white,
                        icon: Icons.edit,
                        label: 'Edit',
                      ),

                      SlidableAction(
                        onPressed: (_) {
                          _deleteProduct(product.id);
                        },
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: 'Delete',
                      ),
                    ],
                  ),

                  child: Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: product.image != null &&
                            product.image!.isNotEmpty
                            ? CachedNetworkImage(
                          height: 65,
                          width: 65,
                          imageUrl: product.image!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                        )
                            : const SizedBox(
                          height: 65,
                          width: 65,
                          child: Icon(Icons.image_not_supported),
                        ),
                      ),

                      title: Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rs. ${product.price}",
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            product.desc,
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
