class Character {
  final int id;
  final String name;
  final String image;
  final List<String> types;
  final int height;
  final int weight;

  Character({
    required this.id,
    required this.name,
    required this.image,
    required this.types,
    required this.height,
    required this.weight,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      image: json['sprites']['front_default'] ?? '',
      height: json['height'],
      weight: json['weight'],
      types: (json['types'] as List)
          .map((e) => e['type']['name'] as String)
          .toList(),
    );
  }
}
