class Lolkek {
  final String name;
  final String? scientificName;
  final String? animalClass;
  final List<String> locations;
  final String? diet;
  final String? habitat;
  final String? lifespan;

  Lolkek({
    required this.name,
    this.scientificName,
    this.animalClass,
    required this.locations,
    this.diet,
    this.habitat,
    this.lifespan,
  });

  factory Lolkek.fromJson(Map<String, dynamic> json) {
    final taxonomy = (json['taxonomy'] ?? {}) as Map<String, dynamic>;
    final characteristics =
        (json['characteristics'] ?? {}) as Map<String, dynamic>;

    return Lolkek(
      name: json['name'] ?? '',
      scientificName: taxonomy['scientific_name'],
      animalClass: taxonomy['class'],
      locations: List<String>.from(json['locations'] ?? []),
      diet: characteristics['diet'],
      habitat: characteristics['habitat'],
      lifespan: characteristics['lifespan'],
    );
  }
}
