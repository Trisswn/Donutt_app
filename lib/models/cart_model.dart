import 'package:flutter/material.dart';
import 'items.dart';

class CartModel extends ChangeNotifier {
  // List of items for sale
  final List<Item> _shopItems = [
    // --- Category: Donuts ---
    Item(
      name: "Classic Glazed",
      price: "30.00",
      imagePath: "lib/images/glaseada.png",
      color: const Color.fromARGB(255, 245, 235, 220),
      category: "Donuts",
      description: "The classic and beloved donut with a simple and perfect sugar glaze."
    ),
    Item(
      name: "Chocolate Sprinkles",
      price: "35.00",
      imagePath: "lib/images/chispas.png",
      color: const Color.fromARGB(255, 210, 180, 160),
      category: "Donuts",
      description: "Covered in rich chocolate frosting and decorated with vibrant rainbow sprinkles."
    ),
    Item(
      name: "Strawberry Frosted",
      price: "32.00",
      imagePath: "lib/images/fresa.png",
      color: const Color.fromARGB(255, 255, 215, 225),
      category: "Donuts",
      description: "A fun and sweet donut with a bright pink, strawberry-flavored frosting."
    ),
    Item(
      name: "Blueberry Donut",
      price: "32.00",
      imagePath: "lib/images/donut.png",
      color: const Color.fromARGB(255, 220, 220, 255),
      category: "Donuts",
      description: "A delicious donut with a light glaze and a hint of blueberry flavor."
    ),
     Item(
      name: "Maple Bacon",
      price: "35.00",
      imagePath: "lib/images/maple.png",
      color: const Color.fromARGB(255, 188, 157, 108), // marrón claro maple
      category: "Donuts",
      description: "Sweet maple-glazed donut topped with crispy bacon pieces."
    ),
      Item(
      name: "Lemon Zest",
      price: "32.00",
      imagePath: "lib/images/lemon.png",
      color: const Color.fromARGB(255, 222, 255, 205), // amarillo limón
      category: "Donuts",
      description: "A refreshing lemon donut with tangy lemon glaze."
    ),

    // --- Category: Snacks ---
    Item(
      name: "Fries",
      price: "25.00",
      imagePath: "lib/images/papas.png",
      color: const Color.fromARGB(255, 189, 80, 80),
      category: "Snacks",
      description: "Crispy, golden-brown french fries, perfectly salted and ready to enjoy."
    ),
    Item(
      name: "Hot Dog",
      price: "20.00",
      imagePath: "lib/images/perro.png",
      color: const Color.fromARGB(255, 216, 180, 146),
      category: "Snacks",
      description: "A classic grilled hot dog served in a soft, warm bun."
    ),
    Item(
      name: "Cheesy Nachos",
      price: "40.00",
      imagePath: "lib/images/nachos.png",
      color: const Color.fromARGB(255, 90, 153, 95),
      category: "Snacks",
      description: "Crunchy tortilla chips topped with a generous layer of warm, melted cheese."
    ),
    
    // --- Category: Drinks ---
    Item(
      name: "Soda",
      price: "18.00",
      imagePath: "lib/images/soda.png",
      color: const Color.fromARGB(255, 255, 135, 135),
      category: "Drinks",
      description: "A refreshing and bubbly carbonated soft drink to quench your thirst."
    ),
    Item(
      name: "Orange Juice",
      price: "22.00",
      imagePath: "lib/images/jugo.png",
      color: const Color.fromARGB(255, 255, 220, 160),
      category: "Drinks",
      description: "Freshly squeezed orange juice, full of vitamins and natural flavor."
    ),
    Item(
     name: "Strawberry Milkshake",
      price: "45.00",
      imagePath: "lib/images/milkshake.png", // asegúrate de tener esta imagen
      color: const Color.fromARGB(255, 255, 182, 193), // un rosa suave que combine con el donut
      category: "Drinks",
      description: "A creamy strawberry milkshake, perfect to enjoy with your donuts."
    ),
    Item(
      name: "Water",
      price: "15.00",
      imagePath: "lib/images/agua.png",
      color: const Color.fromARGB(255, 210, 235, 255),
      category: "Drinks",
      description: "Pure and simple bottled spring water to keep you hydrated."
    ),
    Item(
      name: "Coffee",
      price: "28.00",
      imagePath: "lib/images/cafe.png",
      color: const Color.fromARGB(255, 200, 180, 150),
      category: "Drinks",
      description: "A hot cup of freshly brewed coffee to energize your day."
    ),
  ];

  // List of items in the user's cart
  final List<Item> _cartItems = [];

  // Get list of items for sale
  List<Item> get shopItems => _shopItems;

  // Get cart items
  List<Item> get cartItems => _cartItems;

  // Add item to cart
  void addItemToCart(Item item) {
    _cartItems.add(item);
    notifyListeners();
  }

  // Remove item from cart
  void removeItemFromCart(Item item) {
    _cartItems.remove(item);
    notifyListeners();
  }

  // Calculate total price
  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i].price);
    }
    return totalPrice.toStringAsFixed(2);
  }
}