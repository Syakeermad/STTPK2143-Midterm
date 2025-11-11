class Place {
  final String id;
  final String name;
  final String state;
  final String category;
  final String description;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final String contact;
  final double rating;

  Place({
    required this.id,
    required this.name,
    required this.state,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.contact,
    required this.rating,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      return double.tryParse(value.toString()) ?? 0.0;
    }

    return Place(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',
      state: json['state']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      imageUrl: json['image_url']?.toString() ?? '',
      latitude: parseDouble(json['latitude']),
      longitude: parseDouble(json['longitude']),
      contact: json['contact']?.toString() ?? '',
      rating: parseDouble(json['rating']),
    );
  }
}
