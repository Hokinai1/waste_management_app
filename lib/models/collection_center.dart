class CollectionCenter {
  final int id;
  final String name;
  final String locality;
  final List<String> wasteTypes;
  final String region;
  final String city;
  final String village;
  final String manager;
  final String contact;
  final List<String> collectionDays;
  final String openingHours;
  final String description;

  const CollectionCenter({
    required this.id,
    required this.name,
    required this.locality,
    required this.wasteTypes,
    required this.region,
    required this.city,
    required this.village,
    required this.manager,
    required this.contact,
    required this.collectionDays,
    required this.openingHours,
    required this.description,
  });
}