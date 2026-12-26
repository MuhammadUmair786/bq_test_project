import 'package:bq_test_project/05_navigation_with_data/product_detail_screen.dart';
import 'package:flutter/material.dart';

class StoreItem extends StatelessWidget {
  const StoreItem({
    super.key,
    required this.title,
    required this.subTitle,
    required this.icon,
    this.backgroundColor = Colors.orange,
    required this.price,
  });

  final String title;
  final String subTitle;

  final IconData icon;
  final Color backgroundColor;

  final double price;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              name: title,
              price: "\$${price.toStringAsFixed(2)}",
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: backgroundColor,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(subTitle),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
