import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String name;
  final double amountSpent;
  final IconData icon;
  final Color color;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.amountSpent,
    required this.icon,
    required this.color,
  });
}
