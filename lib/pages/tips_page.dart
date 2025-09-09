import 'package:flutter/material.dart';
import 'package:waste_management_app/models/tip.dart';
import 'package:waste_management_app/pages/tip_detail.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  // Données locales (remplacera le chargement JSON)
  final List<Tip> _tips = const [
    Tip(
      id: 1,
      title: "Notion de déchet",
      content: "Un déchet est toute substance ou tout objet dont le détenteur se défait ou a l'intention ou l'obligation de se défaire. Les déchets peuvent être classés en plusieurs catégories selon leur nature, leur composition et leur impact sur l'environnement.\n\nIl existe deux grandes familles de déchets :\n- Les déchets ménagers : produits par les foyers\n- Les déchets industriels : produits par les entreprises et industries\n\nLa gestion des déchets est l'ensemble des activités qui permettent de traiter les déchets depuis leur production jusqu'à leur élimination ou valorisation finale.",
    ),
    Tip(
      id: 2,
      title: "Types de déchets",
      content: "Les déchets peuvent être classés en plusieurs types selon leur nature :\n\n1. DÉCHETS ORGANIQUES :\n   - Restes alimentaires\n   - Déchets verts (végétaux)\n   - Compostables\n\n2. DÉCHETS RECYCLABLES :\n   - Plastique (bouteilles, emballages)\n   - Verre (bouteilles, pots)\n   - Métal (canettes, conserves)\n   - Papier et carton\n\n3. DÉCHETS NON RECYCLABLES :\n   - Certains plastiques complexes\n   - Couches jetables\n   - Produits hygiéniques\n   - Déchets souillés\n\n4. DÉCHETS SPÉCIAUX :\n   - Piles et batteries\n   - Produits électroniques\n   - Médicaments\n   - Produits chimiques",
    ),
    Tip(
      id: 3,
      title: "Catégories de déchets",
      content: "CATÉGORIES PRINCIPALES DE DÉCHETS :\n\n🔵 DÉCHETS MENAGERS :\n- Ordures ménagères résiduelles\n- Emballages recyclables\n- Verre\n- Déchets verts\n- Encombrants\n\n🟢 DÉCHETS INDUSTRIELS :\n- Déchets industriels banals (DIB)\n- Déchets industriels spéciaux (DIS)\n- Déchets d'activités de soins\n\n🟠 DÉCHETS DANGEREUX :\n- Piles et accumulateurs\n- Produits chimiques\n- Huiles usagées\n- Amiante\n- Solvants",
    ),
    Tip(
      id: 4,
      title: "Statistiques de déchet au Togo",
      content: "SITUATION DES DÉCHETS AU TOGO :\n\n📊 CHIFFRES CLÉS :\n- Production annuelle : environ 1,2 million de tonnes\n- Production par habitant : 0,6 kg/jour en milieu urbain\n- Taux de collecte : 40% en moyenne nationale\n- Taux de recyclage : moins de 5%\n\n🏙️ RÉPARTITION GÉOGRAPHIQUE :\n- Lomé : 750 000 tonnes/an\n- Kara : 150 000 tonnes/an\n- Sokodé : 100 000 tonnes/an\n- Autres villes : 200 000 tonnes/an\n\n🔄 COMPOSITION DES DÉCHETS :\n- Matières organiques : 55%\n- Plastiques : 15%\n- Papiers/cartons : 8%\n- Verre : 5%\n- Métaux : 3%\n- Autres : 14%",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conseils de Recyclage'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _tips.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            child: ListTile(
              title: Text(
                _tips[index].title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TipDetailPage(tip: _tips[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}