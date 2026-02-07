import 'package:flutter/material.dart';
import 'package:popp/Screens/root.dart';
import 'product_details.dart';
import 'names.dart';


class CardVeza extends StatefulWidget {
  final List<ProductItem> cartItems;
  final UserInfo userInfo;

  const CardVeza({super.key, required this.cartItems, required this.userInfo});

  @override
  State<CardVeza> createState() => _CardVezaState();
}

class _CardVezaState extends State<CardVeza> with SingleTickerProviderStateMixin {
  late AnimationController _checkController;
  late Animation<double> _checkScale;

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _checkScale = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _checkController, curve: Curves.elasticOut),
    );
  }

  double getTotal() {
    double total = 0.0;
    for (var item in widget.cartItems) {
      double price = double.tryParse(item.price.replaceAll('\$', '')) ?? 0;
      total += price * item.quantity;
    }
    return total;
  }


  void successDialog() {
    
    _checkController.reset();
    _checkController.forward();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Success", style: TextStyle(color: Colors.white)),
          content: SizedBox(
            height: 150,
            child: Center(
              child: ScaleTransition(
                scale: _checkScale,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 60),
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) =>  Root()),
                  (route) => false,
                );
              },
              child: const Text("OK", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Widget userInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Name: ${widget.userInfo.name}", style: const TextStyle(color: Colors.white)),
          Text("Email: ${widget.userInfo.email}", style: const TextStyle(color: Colors.white70)),
          Text("Address: ${widget.userInfo.address}", style: const TextStyle(color: Colors.white70)),
          Text("Phone: ${widget.userInfo.phone}", style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget productRow(ProductItem item) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Image.asset(item.image, width: 60, height: 60, fit: BoxFit.cover),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(height: 4),
                Text("Color: ${item.color}", style: const TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 4),
                Text("Qty: ${item.quantity}", style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          Text(
            "\$${(double.parse(item.price.replaceAll('\$', '')) * item.quantity).toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double total = getTotal();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Cart", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            userInfoSection(),
            Expanded(
              child: widget.cartItems.isEmpty
                  ? const Center(
                      child: Text(
                        "Your cart is empty",
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: widget.cartItems.length,
                      itemBuilder: (context, index) {
                        return productRow(widget.cartItems[index]);
                      },
                    ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.06),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total", style: TextStyle(color: Colors.white70, fontSize: 18)),
                  Text("\$${total.toStringAsFixed(2)}",
                      style: const TextStyle(
                          color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.cartItems.isEmpty ? null : successDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Complete Purchase",
                  style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
