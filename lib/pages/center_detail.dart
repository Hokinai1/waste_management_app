import 'package:flutter/material.dart';
import 'package:waste_management_app/models/collection_center.dart';

class CenterDetailPage extends StatelessWidget {
  final CollectionCenter center;

  const CenterDetailPage({super.key, required this.center});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du Centre'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Center(
              child: Column(
                children: [
                  const Icon(Icons.location_on, size: 60, color: Color(0xFF2E7D32)),
                  const SizedBox(height: 10),
                  Text(
                    center.name,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    center.locality,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            
            // Informations détaillées
            _buildInfoItem('Région', center.region),
            _buildInfoItem('Ville', center.city),
            _buildInfoItem('Village/Quartier', center.village),
            
            const SizedBox(height: 15),
            _buildInfoItem('Types de déchets', center.wasteTypes.join(', ')),
            
            const SizedBox(height: 15),
            _buildInfoItem('Responsable', center.manager),
            _buildInfoItem('Contact', center.contact),
            
            const SizedBox(height: 15),
            _buildInfoItem('Jours de collecte', center.collectionDays.join(', ')),
            _buildInfoItem('Horaires d\'ouverture', center.openingHours),
            
            const SizedBox(height: 15),
            _buildInfoItem('Description', center.description),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}