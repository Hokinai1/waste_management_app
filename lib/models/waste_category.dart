import 'package:flutter/material.dart';

class WasteCategory {
  final int id;
  final String name;
  final IconData icon;
  final String description;
  final Color color;

  const WasteCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.color,
  });
}