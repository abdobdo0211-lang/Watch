import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'cart.dart';

class ProductItem {
  final String image;
  final String name;
  final String price;
  final int quantity;
  final String color;

  ProductItem({
    required this.image,
    required this.name,
    required this.price,
    required this.quantity,
    required this.color,
  });
}

class ProductDetails extends StatefulWidget {
  final String image;
  final String name;
  final String price;
  final List<ProductItem> cartItems;

  const ProductDetails({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.cartItems,
    required void Function(ProductItem item) onAddToCart, required List likedItems,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int quantity = 1;
  bool isFavorite = false;
  String selectedColor = "Red";

  @override
  Widget build(BuildContext context) {
    double basePrice = double.parse(widget.price.replaceAll('\$', ''));
    double totalPrice = basePrice * quantity;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Hero(
            tag: widget.image,
            child: Center(
              child: Image.asset(
                widget.image,
                height: 250,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                color: Colors.black,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
              
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          "\$${totalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                   
                    const Text(
                      "Elegant analog watch with smooth silicone strap and rose gold accents. Perfect for casual or formal occasions.",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                
                    Row(
                      children: [
                        const Text(
                          "Colors:",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        const SizedBox(width: 10),
                        ...["Red", "Blue", "Green"].map((color) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedColor = color;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: color == "Red"
                                    ? Colors.red
                                    : color == "Blue"
                                    ? Colors.blue
                                    : Colors.green,
                                border: Border.all(
                                  color: selectedColor == color
                                      ? Colors.white
                                      : Colors.transparent,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          quantity.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              quantity++;
                            });

                           
                            Flushbar(
                              message: "Added one more item! Total: $quantity",
                              duration: const Duration(seconds: 2),
                              margin: const EdgeInsets.all(10),
                              borderRadius: BorderRadius.circular(10),
                              backgroundColor: Colors.green.shade600,
                              flushbarPosition: FlushbarPosition.TOP,
                              animationDuration: const Duration(
                                milliseconds: 500,
                              ),
                            ).show(context);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                  
                    Row(
                      children: [
                        Text(
                          "Base: ${widget.price}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            final newItem = ProductItem(
                              image: widget.image,
                              name: widget.name,
                              price: widget.price,
                              quantity: quantity,
                              color: selectedColor,
                            );

                         
                            widget.cartItems.add(newItem);

                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${widget.name.split('\n').first} added to cart!",
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: Colors.green.shade600,
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.only(
                                  top: 10,
                                  left: 20,
                                  right: 20,
                                ),
                              ),
                            );

                            setState(() {});
                          },
                          child: Container(
                            width: 120,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.white),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: Row(
                                children: const [
                                  Text(
                                    "Add Cart",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.shopping_cart_outlined,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
