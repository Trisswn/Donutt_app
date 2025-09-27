import 'package:flutter/material.dart';

class Item {
  final String name;
  final String price;
  final String imagePath;
  final Color color;
  final String category;
  final String description; // <-- AÑADE ESTA LÍNEA

  Item({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.color,
    required this.category,
    required this.description, // <-- AÑADE ESTO AL CONSTRUCTOR
  });
}