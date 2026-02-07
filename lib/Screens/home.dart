import 'package:flutter/material.dart';
import 'product_details.dart';
import 'cart.dart';

class Home extends StatefulWidget {
  final List<ProductItem> cartItems; // Cart مشترك

  const Home({super.key, required this.cartItems});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final PageController _controller = PageController(viewportFraction: 0.88);

  final List<Map<String, String>> items = [
    {
      "image": "images/watch1-removebg-preview.png",
      "name": "GUESS MAX Mens\nBlue Rose Gold Tone\nAnalog Watch",
      "price": "\$120",
    },
    {
      "image": "images/watch2-removebg-preview.png",
      "name": "GUESS MAX Mens\nBlue Rose Gold Tone\nAnalog Watch",
      "price": "\$140",
    },
    {
      "image": "images/watch3-removebg-preview.png",
      "name": "GUESS MAX Mens\nBlue Rose Gold Tone\nAnalog Watch",
      "price": "\$160",
    },
    {
      "image": "images/watch4-removebg-preview.png",
      "name": "GUESS MAX Mens\nBlue Rose Gold Tone\nAnalog Watch",
      "price": "\$230",
    },
    {
      "image": "images/watch5-removebg-preview.png",
      "name": "GUESS MAX Mens\nBlue Rose Gold Tone\nAnalog Watch",
      "price": "\$200",
    },
  ];

  double currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        currentPage = _controller.page ?? 0;
      });
    });
  }

  void addToCart(ProductItem item) {
    setState(() {
      widget.cartItems.add(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item.name.split('\n').first} added to cart!"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔝 Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Discover",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.notifications_none, size: 28),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 🟦 Offers Slider
              SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    double scale = (1 - (currentPage - index).abs()).clamp(
                      0.85,
                      1.0,
                    );
                    return TweenAnimationBuilder(
                      duration: const Duration(milliseconds: 300),
                      tween: Tween(begin: scale, end: scale),
                      builder: (context, value, child) {
                        return Transform.scale(scale: value, child: child);
                      },
                      child: _offerCard(items[index]),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // 🔥 Popular Products
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Popular Products",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return _productCard(items[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _offerCard(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              item['name']!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Image.asset(item['image']!, height: 120, fit: BoxFit.contain),
        ],
      ),
    );
  }

  Widget _productCard(Map<String, String> item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => ProductDetails(
                      image: item['image']!,
                      name: item['name']!,
                      price: item['price']!,
                      cartItems: widget.cartItems,
                      onAddToCart: addToCart, likedItems: [], 
                    ),
                  ),
                );
              },
              child: Hero(
                tag: item['image']!,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(item['image']!, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item['name']!.split('\n').first,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(item['price']!, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
