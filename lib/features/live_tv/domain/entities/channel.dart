class Channel {
  final String id;
  final String name;
  final String logoUrl;
  final String streamUrl;
  final String category;
  final bool isFavorite;
  final String? description;

  Channel({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.streamUrl,
    required this.category,
    this.isFavorite = false,
    this.description,
  });
  
  Channel copyWith({
    bool? isFavorite,
  }) {
    return Channel(
      id: id,
      name: name,
      logoUrl: logoUrl,
      streamUrl: streamUrl,
      category: category,
      isFavorite: isFavorite ?? this.isFavorite,
      description: description,
    );
  }
}