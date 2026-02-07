import 'package:flutter/material.dart';
import 'cart.dart';
import 'product_details.dart';

class Likes extends StatelessWidget {
  final List<ProductItem> likedItems;

  const Likes({super.key, required this.likedItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Likes"),
        backgroundColor: Colors.black,
      ),
      body: likedItems.isEmpty
          ? const Center(
              child: Text(
                "No liked products yet",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: likedItems.length,
              itemBuilder: (context, index) {
                final item = likedItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Image.asset(item.image, width: 60, height: 60, fit: BoxFit.cover),
                    title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("\$${item.price}"),
                  ),
                );
              },
            ),
    );
  }
}
