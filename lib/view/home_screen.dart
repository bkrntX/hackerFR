import "../widgets/screen_style.dart";

import 'package:flutter/material.dart';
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
      MaterialPageRoute(builder: (context) => AddProductScreen(productId: id)),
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
          content: const Text("Are you sure you want to delete this product?"),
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
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    final success = await context.read<ProductViewModel>().deleteProduct(id);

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
      appBar: AppBar(title: const Text('Products', style: titleStyle)),
      body: ScreenBody(
        width: 720,
        children: [
          DisplayPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'CATALOG',
                  style: TextStyle(
                    color: mint,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      vm.loading ? '…' : vm.allProducts.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Total products',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              for (final fruit in fruits.toSet())
                Text(
                  "${fruit == 'apple'
                      ? '🍎'
                      : fruit == 'mango'
                      ? '🥭'
                      : '🍇'}  $fruit",
                  style: const TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 26),
          const Text(
            'All Products',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
          if (!vm.loading && vm.allProducts.isNotEmpty)
            const Text(
              'Swipe left on a product to edit or delete it.',
              style: noteStyle,
            ),
          const SizedBox(height: 12),
          if (vm.loading)
            const LoadingShimmer()
          else if (vm.allProducts.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    Icon(Icons.inventory_2_outlined, color: ocean, size: 44),
                    SizedBox(height: 14),
                    Text(
                      'No products yet',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Tap + to add your first product.',
                      textAlign: TextAlign.center,
                      style: noteStyle,
                    ),
                  ],
                ),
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
                    extentRatio: 0.62,
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        flex: 1,
                        onPressed: (_) {
                          _editProduct(product.id);
                        },
                        backgroundColor: ocean,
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
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: SizedBox.square(
                              dimension: 72,
                              child: ColoredBox(
                                color: paper,
                                child:
                                    product.image != null &&
                                        product.image!.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: product.image!,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(
                                              Icons.broken_image_outlined,
                                              color: muted,
                                            ),
                                      )
                                    : const Icon(
                                        Icons.image_outlined,
                                        color: muted,
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: ink,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  "Rs. ${product.price}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: ocean,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(product.desc, style: noteStyle),
                              ],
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
