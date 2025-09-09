import 'package:flutter/material.dart';
import 'package:waste_management_app/models/waste_category.dart';
import 'package:waste_management_app/models/collection_center.dart';
import 'package:waste_management_app/pages/category_detail.dart';
import 'package:waste_management_app/pages/center_detail.dart';
import 'package:waste_management_app/widgets/category_card.dart';
import 'package:waste_management_app/widgets/center_card.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  // Données locales (remplacera le chargement JSON)
  final List<WasteCategory> _categories = const [
    WasteCategory(
      id: 1,
      name: "Plastique",
      icon: Icons.local_drink,
      description: "Les déchets plastiques mettent entre 100 et 1000 ans à se décomposer. Il est important de les trier correctement pour favoriser leur recyclage. Rincez les emballages avant de les jeter.",
      color: Color(0xFFE57373),
    ),
    WasteCategory(
      id: 2,
      name: "Verre",
      icon: Icons.wine_bar,
      description: "Le verre est 100% recyclable à l'infini. Pensez à bien le laver avant de le jeter dans les conteneurs appropriés. Attention, la vaisselle en verre ne se recycle pas.",
      color: Color(0xFF64B5F6),
    ),
    WasteCategory(
      id: 3,
      name: "Papier",
      icon: Icons.description,
      description: "Le papier et le carton sont recyclables 5 à 7 fois. Évitez de les jeter s'ils sont souillés par des aliments ou des produits gras.",
      color: Color(0xFFFFB74D),
    ),
    WasteCategory(
      id: 4,
      name: "Métal",
      icon: Icons.build,
      description: "Les métaux (acier, aluminium) sont recyclables à l'infini. Les canettes, boîtes de conserve et aérosols doivent être vidés avant recyclage.",
      color: Color(0xFF81C784),
    ),
  ];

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
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Header avec image
          Container(
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/background_home.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  // ignore: deprecated_member_use
                  Colors.black.withOpacity(0.4),
                  BlendMode.darken,
                ),
              ),
            ),
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Gestion Responsable des Déchets',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black,
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Catégories de déchets
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catégories de déchets',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CategoryDetailPage(category: _categories[index]),
                            ),
                          );
                        },
                        child: CategoryCard(category: _categories[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Centres de collecte
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Centres de collecte à proximité',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 10),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}