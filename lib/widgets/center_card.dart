import 'package:flutter/material.dart';
import 'package:waste_management_app/models/collection_center.dart';

class CenterCard extends StatelessWidget {
  final CollectionCenter center;

  const CenterCard({super.key, required this.center});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.location_on, color: Color(0xFF2E7D32), size: 30),
        title: Text(
          center.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          center.locality,
          style: const TextStyle(fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}