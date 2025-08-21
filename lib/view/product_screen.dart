import 'package:firebase_online_class/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    final ProductController productController = Get.put(ProductController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text(
          "Product Screen",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: "Enter your Title",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  hintText: "Enter your description",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                productController.addProduct(
                  titleController.text,
                  descriptionController.text,
                );
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
