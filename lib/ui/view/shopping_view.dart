import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/ui/view/shopping_controller.dart';
import 'package:test_app/ui/view/widgets/productcard.dart';
import 'package:test_app/utils/mycustom_button.dart';

class ShoppingView extends StatelessWidget {
  const ShoppingView({super.key});

  @override
  Widget build(BuildContext context) {
    final ShoppingController controller = Get.put(ShoppingController());

    return Scaffold(
      backgroundColor: Colors.deepOrange.shade700,
      appBar: AppBar(
        backgroundColor: Colors.deepOrange.shade700,
        centerTitle: true,
        title: const Text(
          "Shopping App",
          style: TextStyle(color: Colors.white),
        ),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.refresh, color: Colors.white),
        //     onPressed: () {
        //       controller.selectedAmount.value = 0; // Reset total
        //     },
        //   ),
        // ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.products.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
                  itemCount: controller.products.length,
                  // physics: const NeverScrollableScrollPhysics(),
                  // shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final product = controller.products[index];
                    return ProductCard(
                      product: product,
                      onAddToCart: () => controller.addToCart(product),
                    );
                  },
                );
              }),
            ),
            Obx(
              () => Padding(
                padding: const EdgeInsets.all(12.0),
                child:
                    controller.isLoadingAmount.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                          'Total amount: \$${controller.selectedAmount.value.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
              ),
            ),
            Divider(color: Colors.white),

            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FloatingActionButton(
                  heroTag: "btn1",
                  backgroundColor: Colors.white,
                  shape: const CircleBorder(),
                  onPressed: () {
                    controller.selectedAmount.value = 0; // Reset total
                  },
                  child: const Icon(Icons.refresh, color: Colors.deepOrange),
                ),
                FloatingActionButton.extended(
                  heroTag: "btn2",
                  backgroundColor: Colors.white,
                  onPressed: () {
                    controller.cartCount.value = 0;
                  },
                  icon: const Icon(
                    Icons.add_shopping_cart_rounded,
                    color: Colors.deepOrange,
                  ),
                  label: Obx(
                    () => Text(
                      "${controller.cartCount.value} Items", // ✅ show count
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 0),
          ],
        ),
      ),
    );
  }
}
