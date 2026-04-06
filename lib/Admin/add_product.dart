import 'dart:io';

import 'package:ecommerce_app/widget/support_widget.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {

  final ImagePicker picker = ImagePicker();
  File? selectedImage;
  TextEditingController productNameController = TextEditingController();

 Future getImage()async{
   var image = await picker.pickImage(source: ImageSource.gallery);
   selectedImage = File(image!.path);
   setState(() {

   });
 }
 uploadItem(){
   if(selectedImage != null && productNameController.text !=""){
     String addId = randomAlpha(10);
     Reference firebaseStorageRef = FirebaseStorage.instance.ref().child("products").child(addId);

   }
 }

  String? selectedCategory;
  List<String> categories = ["Laptop", "Apple watch", "TV", "Headphone"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(Icons.arrow_back_ios_new_outlined),
        ),
        title: Text("Add Product", style: AppWidget.semiTextStyle()),
      ),

      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// IMAGE
              Text(
                "Upload the product image",
                style: AppWidget.normalTextStyle(),
              ),
              const SizedBox(height: 20),

              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey[300],
                ),
                child: Icon(
                  Icons.add_a_photo_outlined,
                  size: 50,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 20),

              /// PRODUCT NAME
              Text("Product Name", style: AppWidget.normalTextStyle()),
              const SizedBox(height: 10),

              TextFormField(
                controller: productNameController,
                decoration: InputDecoration(
                  hintText: "Enter the product name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// DROPDOWN (SAME LIKE TEXTFIELD)
              Text("Product Category", style: AppWidget.normalTextStyle()),
              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: selectedCategory,
                items: categories.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item));
                }).toList(),

                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },

                decoration: InputDecoration(
                  hintText: "Select Category",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                ),
              ),
              SizedBox(height:  30,),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text("Add Product", style: TextStyle(fontSize: 22)),
                ),
              ),
              SizedBox(height: 10,)
            ],
          ),
        ),
      ),
    );
  }
}
