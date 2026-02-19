import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String category;
  final List<String> imageUrls;
  final String? arModelUrl;
  final double rating;
  final int reviewCount;
  final List<String> colors;
  final String dimensions;
  final String material;
  final bool isFeatured;
  final bool isNew;

  Product({
    String? id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.imageUrls,
    this.arModelUrl,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.colors = const [],
    this.dimensions = '',
    this.material = '',
    this.isFeatured = false,
    this.isNew = false,
  }) : id = id ?? _uuid.v4();

  double get discount =>
      originalPrice != null ? ((originalPrice! - price) / originalPrice! * 100) : 0;

  bool get hasDiscount => originalPrice != null && originalPrice! > price;
  bool get hasAR => arModelUrl != null && arModelUrl!.isNotEmpty;
}

class CartItem {
  final Product product;
  int quantity;
  final String? selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedColor,
  });

  double get totalPrice => product.price * quantity;
}

class AppUser {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final List<String> wishlistIds;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.wishlistIds = const [],
  });
}

class ProductCategory {
  final String name;
  final IconData icon;
  final String imageUrl;

  const ProductCategory({
    required this.name,
    required this.icon,
    required this.imageUrl,
  });
}
