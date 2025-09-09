import 'package:flutter/material.dart';
import 'package:waste_management_app/models/collection_center.dart';
import 'package:waste_management_app/pages/center_detail.dart';
import 'package:waste_management_app/widgets/center_card.dart';

class CentersPage extends StatelessWidget {
  const CentersPage({super.key});

  // Données locales (remplacera le chargement JSON)
  final List<CollectionCenter> _centers = const [
    CollectionCenter(
      id: 1,
      name: "Centre de Tri Municipal",
      locality: "Lomé",
      wasteTypes: ["Plastique", "Verre", "Papier", "Métal"],
      region: "Maritime",
      city: "Lomé",
      village: "Tokoin",
      manager: "Jean Koffi",
      contact: "+228 90 12 34 56",
      collectionDays: ["Lundi", "Jeudi"],
      openingHours: "7h-17h",
      description: "Centre principal de tri des déchets de la ville de Lomé",
    ),
    CollectionCenter(
      id: 2,
      name: "Point de Collecte d'Agoè",
      locality: "Agoè",
      wasteTypes: ["Plastique", "Verre"],
      region: "Maritime",
      city: "Lomé",
      village: "Agoè-Nyivé",
      manager: "Ama Mensah",
      contact: "+228 91 23 45 67",
      collectionDays: ["Mardi", "Vendredi"],
      openingHours: "8h-16h",
      description: "Point de collecte spécialisé dans les déchets plastiques et verre",
    ),
    CollectionCenter(
      id: 3,
      name: "Centre Écologique de Kara",
      locality: "Kara",
      wasteTypes: ["Plastique", "Papier", "Métal", "Déchets organiques"],
      region: "Kara",
      city: "Kara",
      village: "Kozah",
      manager: "Kossi Adambounou",
      contact: "+228 92 34 56 78",
      collectionDays: ["Lundi", "Mercredi", "Vendredi"],
      openingHours: "7h30-16h30",
      description: "Centre écologique acceptant divers types de déchets pour recyclage et compostage",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Centres de Collecte'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _centers.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CenterDetailPage(center: _centers[index]),
                ),
              );
            },
            child: CenterCard(center: _centers[index]),
          );
        },
      ),
    );
  }
}