import 'package:flutter/material.dart';
import 'product_details.dart';

class Search extends StatefulWidget {
  final List<ProductItem> cartItems;

  const Search({super.key, required this.cartItems});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> with SingleTickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();
  String selectedCategory = 'All'; // Man, Woman

  List<ProductItem> allProducts = [
    ProductItem(
        image: "images/watch1-removebg-preview.png",
        name: "Watch Mans",
        price: "150",
        quantity: 1,
        color: "Black"),
    ProductItem(
        image: "images/watch7-removebg-preview.png",
        name: "Watch Mans 7",
        price: "120",
        quantity: 1,
        color: "Blue"),
    ProductItem(
        image: "images/watch2-removebg-preview.png",
        name: "Watch Mans 2",
        price: "200",
        quantity: 1,
        color: "Black"),
    ProductItem(
        image: "images/watch8-removebg-preview.png",
        name: "Watch Women",
        price: "170",
        quantity: 1,
        color: "Black"),
    ProductItem(
        image: "images/watch5-removebg-preview.png",
        name: "Watch Women 5",
        price: "150",
        quantity: 1,
        color: "Black"),
  ];

  List<ProductItem> filteredProducts = [];

  late AnimationController _animController;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );

    _animController.forward();
  }

  void filterProducts(String query) {
    final categoryProducts = allProducts.where((item) {
      final matchesQuery =
          item.name.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = (selectedCategory == 'All') ||
          (selectedCategory == 'Man' && allProducts.indexOf(item) < 3) ||
          (selectedCategory == 'Woman' && allProducts.indexOf(item) >= 3);
      return matchesQuery && matchesCategory;
    }).toList();

    setState(() {
      filteredProducts = categoryProducts;
      _animController.reset();
      _animController.forward();
    });
  }

  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
      filterProducts(searchController.text);
    });
  }

  Widget productCard(ProductItem item) {
    return FadeTransition(
      opacity: _fade,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                item.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name,
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text("\$${item.price}",
                      style:
                          const TextStyle(color: Colors.black54, fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Search", style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
           
            TextField(
              controller: searchController,
              onChanged: filterProducts,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: "Search for products...",
                hintStyle: TextStyle(color: Colors.grey.shade600),
                prefixIcon: const Icon(Icons.search, color: Colors.black),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

        
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => changeCategory('Man'),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: selectedCategory == 'Man'
                          ? Colors.black
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Man",
                      style: TextStyle(
                        color: selectedCategory == 'Man'
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => changeCategory('Woman'),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
                    decoration: BoxDecoration(
                      color: selectedCategory == 'Woman'
                          ? Colors.black
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Woman",
                      style: TextStyle(
                        color: selectedCategory == 'Woman'
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(
                      child: Text(
                        "No products found",
                        style: TextStyle(color: Colors.black54, fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return productCard(filteredProducts[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
