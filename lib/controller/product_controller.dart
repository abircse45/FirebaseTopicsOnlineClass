import 'package:firebase_online_class/models/product_model.dart';
import 'package:firebase_online_class/services/product_services.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final ProductService productService = ProductService();

  var product = <ProductModel>[].obs;

  void addProduct(String title, String description) async {
    final product = ProductModel(title: title, description: description);
    productService.addProduct(product);
  }

  @override
  void onInit() {
    super.onInit();
    getProduct();
  }

  getProduct() async {
    product.value = await productService.getProduct();
  }
}
