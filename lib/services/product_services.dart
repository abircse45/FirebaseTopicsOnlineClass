import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_online_class/controller/product_controller.dart';
import 'package:firebase_online_class/models/product_model.dart';
import 'package:get/get.dart';

class ProductService {
  final CollectionReference collectionReference = FirebaseFirestore.instance
      .collection("products");

  Future<void> addProduct(ProductModel product) async {
    collectionReference.add(product.toJson());
  }



  Future<List<ProductModel>> getProduct() async {
    try {
      QuerySnapshot snapshot = await collectionReference.get();

      return snapshot.docs
          .map((doc) =>
          ProductModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }


}
