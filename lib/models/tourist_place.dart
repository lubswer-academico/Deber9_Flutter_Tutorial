/// Modelo de datos para un sitio turístico (NO es un Widget, es una clase de datos).
class TouristPlace {
  const TouristPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.favoriteCount,
  });

  final int id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final int favoriteCount;

  /// Convierte un registro JSON de Supabase (snake_case) a un objeto TouristPlace.
  factory TouristPlace.fromJson(Map<String, dynamic> json) {
    return TouristPlace(
      id: json['id'] as int,
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
      imageUrl: json['image_url'] as String,
      favoriteCount: (json['favorite_count'] as int?) ?? 0,
    );
  }
}
