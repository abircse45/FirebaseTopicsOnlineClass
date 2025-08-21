import 'package:firebase_online_class/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductGetScreen extends StatefulWidget {
  const ProductGetScreen({super.key});

  @override
  State<ProductGetScreen> createState() => _ProductGetScreenState();
}

class _ProductGetScreenState extends State<ProductGetScreen> {

  final ProductController productController = Get.put(ProductController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Get Screen"),
      ),
      body: Obx((){
        return ListView.builder(
          itemCount: productController.product.length ,
          itemBuilder: (context,index){
            var data =  productController.product[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 5,
                child: ListTile(
                  title: Text("${data.title}",style: TextStyle(fontSize: 20,color: Colors.black),),
                  subtitle: Text("${data.description}"),
                ),
              ),
            );

          },
        );
      }),
    );
  }
}
