import 'package:flutter/material.dart';

import 'components/store_item.dart';

class ProductGalleryScreen extends StatelessWidget {
  const ProductGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gadget Store"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 20,
          children: [
            const Text(
              "Available Items",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            StoreItem(
              title: "Laptop",
              subTitle: "Apple",
              icon: Icons.laptop,
              backgroundColor: Colors.blue,
              price: 491.4545464564564,
            ),
            StoreItem(
              title: "Mobile",
              subTitle: "Vivo",
              icon: Icons.mobile_friendly,
              backgroundColor: Colors.green,
              price: 299.993453453454343,
            ),
          ],
        ),
      ),
    );
  }
}
