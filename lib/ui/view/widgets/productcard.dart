import 'package:flutter/material.dart';
import 'package:test_app/models/product_model.dart';
import 'package:test_app/utils/mycustom_button.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onAddToCart;

  const ProductCard({
    Key? key,
    required this.product,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.productName,
                      style: const TextStyle(fontSize: 15),
                    ),
                    Text(
                      product.productDescription,
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                ),
                Text(
                  '\$${product.price}',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 10),
            MycustomButton(
              height: 40,
              backgroundColor: Colors.deepOrange,
              title: "Add to Cart",
              titleTextStyle: TextStyle(fontSize: 14, color: Colors.white),
              onPressed: onAddToCart,
            ),
          ],
        ),
      ),
    );
  }
}
