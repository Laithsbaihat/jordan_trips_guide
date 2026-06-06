class PlaceModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final String city;
  final String assetImage;
  final String networkImage;
  final String mapUrl;
  final double rating;
  bool isSaved;

  PlaceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.city,
    required this.assetImage,
    required this.networkImage,
    required this.mapUrl,
    required this.rating,
    this.isSaved = false,
  });

  bool matchesSearch(String query) {
    final lowerQuery = query.toLowerCase();
    return title.toLowerCase().contains(lowerQuery) ||
        city.toLowerCase().contains(lowerQuery) ||
        category.toLowerCase().contains(lowerQuery);
  }
}
