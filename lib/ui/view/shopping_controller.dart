import 'package:get/get.dart';
import 'package:test_app/models/product_model.dart';

class ShoppingController extends GetxController {
  final products = <ProductModel>[].obs;
  final selectedAmount = 0.0.obs;
  final isLoadingAmount = false.obs;
  final isLoading = true.obs; // 🔹 Ye naya flag data load ke liye
  RxInt cartCount = 0.obs;

  void fetchData() async {
    isLoading.value = true; // 🔹 loader start
    await Future.delayed(const Duration(seconds: 2));

    var productResult = [
      ProductModel(
        id: 1,
        price: 30,
        productDescription: 'A soft cotton t-shirt, perfect for casual wear.',
        productImage: 'abd',
        productName: 'Classic Cotton Tee',
      ),
      ProductModel(
        id: 2,
        price: 40,
        productDescription: 'Comfortable denim jeans with a slim fit design.',
        productImage: 'abd',
        productName: 'Slim Fit Jeans',
      ),
      ProductModel(
        id: 3,
        price: 49.5,
        productDescription:
            'Stylish sneakers for everyday comfort and fashion.',
        productImage: 'abd',
        productName: 'Everyday Sneakers',
      ),
      ProductModel(
        id: 4,
        price: 25.5,
        productDescription:
            'A lightweight hoodie, ideal for layering in any season.',
        productImage: 'abd',
        productName: 'Lightweight Hoodie',
      ),
      ProductModel(
        id: 5,
        price: 15.5,
        productDescription:
            'A classic baseball cap to complete your casual look.',
        productImage: 'abd',
        productName: 'Classic Cap',
      ),
    ];

    products.assignAll(productResult);
    isLoading.value = false; // 🔹 loader stop
  }

  void addToCart(ProductModel product) async {
    isLoadingAmount.value = true;
    await Future.delayed(const Duration(seconds: 1));
    selectedAmount.value += product.price;
    cartCount.value++;
    isLoadingAmount.value = false;
  }

  void resetCart() {
    selectedAmount.value = 0.0;
    cartCount.value = 0;
  }

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }
}
