import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';

class MockData {
  /// List of expense categories with specific Material 3 colors.
  static final List<CategoryModel> categories = [
    CategoryModel(
      id: 'cat_food',
      name: 'Food',
      amountSpent: 6450.0,
      icon: Icons.restaurant,
      color: const Color(0xFFFF9F43), // Orange accent
    ),
    CategoryModel(
      id: 'cat_travel',
      name: 'Travel',
      amountSpent: 3200.0,
      icon: Icons.directions_car,
      color: const Color(0xFF0984E3), // Blue accent
    ),
    CategoryModel(
      id: 'cat_shopping',
      name: 'Shopping',
      amountSpent: 8150.0,
      icon: Icons.shopping_bag,
      color: const Color(0xFFE84393), // Pink accent
    ),
    CategoryModel(
      id: 'cat_entertainment',
      name: 'Entertainment',
      amountSpent: 2100.0,
      icon: Icons.sports_esports,
      color: const Color(0xFF6C5CE7), // Purple accent
    ),
    CategoryModel(
      id: 'cat_bills',
      name: 'Bills',
      amountSpent: 3800.0,
      icon: Icons.receipt_long,
      color: const Color(0xFF00B894), // Teal accent
    ),
    CategoryModel(
      id: 'cat_health',
      name: 'Health',
      amountSpent: 1150.0,
      icon: Icons.favorite,
      color: const Color(0xFFD63031), // Red accent
    ),
  ];

  /// List of 7 mock transactions.
  static final List<TransactionModel> transactions = [
    TransactionModel(
      id: 'tx_1',
      title: 'Starbucks Coffee',
      amount: 350.0,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      category: 'Food',
      icon: Icons.local_cafe,
    ),
    TransactionModel(
      id: 'tx_2',
      title: 'Uber Ride',
      amount: 650.0,
      date: DateTime.now().subtract(const Duration(hours: 5)),
      category: 'Travel',
      icon: Icons.directions_car,
    ),
    TransactionModel(
      id: 'tx_3',
      title: 'Zara Fashion Store',
      amount: 4200.0,
      date: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      category: 'Shopping',
      icon: Icons.shopping_bag,
    ),
    TransactionModel(
      id: 'tx_4',
      title: 'Netflix Premium',
      amount: 649.0,
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: 'Entertainment',
      icon: Icons.movie,
    ),
    TransactionModel(
      id: 'tx_5',
      title: 'State Electricity Bill',
      amount: 2800.0,
      date: DateTime.now().subtract(const Duration(days: 3, hours: 4)),
      category: 'Bills',
      icon: Icons.electric_bolt,
    ),
    TransactionModel(
      id: 'tx_6',
      title: 'Apollo Pharmacy',
      amount: 850.0,
      date: DateTime.now().subtract(const Duration(days: 4)),
      category: 'Health',
      icon: Icons.medical_services,
    ),
    TransactionModel(
      id: 'tx_7',
      title: 'Supermarket Grocery',
      amount: 1200.0,
      date: DateTime.now().subtract(const Duration(days: 5, hours: 1)),
      category: 'Food',
      icon: Icons.shopping_cart,
    ),
  ];
}
