import 'package:flutter/material.dart';
import 'package:popp/Screens/cart.dart';
import 'package:popp/Screens/home.dart';
import 'package:popp/Screens/profile.dart';
import 'package:popp/Screens/search.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'product_details.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int _currentIndex = 0;

  
  List<ProductItem> cartItems = [];

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      Home(cartItems: cartItems), 
      Cart(cartItems: cartItems),
      Search(cartItems: cartItems),
      Profile(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 15, left: 15, right: 15),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: SalomonBottomBar(
            currentIndex: _currentIndex,
            onTap: (i) => setState(() => _currentIndex = i),
            itemPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            items: [
              SalomonBottomBarItem(
                icon: const Icon(Icons.home),
                title: const Text("Home"),
                selectedColor: Colors.black,
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.shopping_cart_outlined),
                title: const Text("Cart"),
                selectedColor: Colors.black,
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.search),
                title: const Text("Search"),
                selectedColor: Colors.black,
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.person),
                title: const Text("Profile"),
                selectedColor: Colors.teal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

