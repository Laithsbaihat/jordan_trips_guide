import '../models/category_model.dart';
import '../models/place_model.dart';

class PlaceController {
  final List<CategoryModel> _categories = const [
    CategoryModel(name: 'All', iconName: 'apps'),
    CategoryModel(name: 'Historical', iconName: 'museum'),
    CategoryModel(name: 'Nature', iconName: 'park'),
    CategoryModel(name: 'Sea', iconName: 'water'),
    CategoryModel(name: 'Adventure', iconName: 'hiking'),
  ];

  final List<PlaceModel> _places = [
    PlaceModel(
      id: 1,
      title: 'Petra Treasury',
      city: 'Ma’an',
      category: 'Historical',
      assetImage: 'assets/images/petra_asset.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/The%20Treasury%2C%20Petra.jpg',     
      mapUrl: 'https://maps.google.com/?q=Petra+Jordan',
      rating: 4.9,
      description:
          'Petra is one of the most famous historical places in Jordan. It is known for the Treasury, rock-cut architecture, and its unique Nabatean history.',
    ),
    PlaceModel(
      id: 2,
      title: 'Wadi Rum Desert',
      city: 'Aqaba',
      category: 'Adventure',
      assetImage: 'assets/images/wadi_rum_asset.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Jordan%2C%20Wadi%20Rum%20Desert%2C%20Infinite%20Spaces%202.jpg',
      mapUrl: 'https://maps.google.com/?q=Wadi+Rum+Jordan',
      rating: 4.8,
      description:
          'Wadi Rum is a beautiful desert area in southern Jordan. Visitors can enjoy jeep tours, camping, hiking, and watching the sunset between the mountains.',
    ),
    PlaceModel(
      id: 3,
      title: 'Dead Sea',
      city: 'Balqa',
      category: 'Nature',
      assetImage: 'assets/images/logo.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Jordan%20Dead%20sea.jpg',
      mapUrl: 'https://maps.google.com/?q=Dead+Sea+Jordan',
      rating: 4.7,
      description:
          'The Dead Sea is famous for its very salty water and relaxing resorts. It is one of the lowest points on Earth and a popular place for wellness tourism.'
          'It is recommended for students and tourists.',
    ),
    PlaceModel(
      id: 4,
      title: 'Jerash Roman City',
      city: 'Jerash',
      category: 'Historical',
      assetImage: 'assets/images/logo.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Jerash%20Roman%20Ruins.jpg',
      mapUrl: 'https://maps.google.com/?q=Jerash+Jordan',
      rating: 4.6,
      description:
          'Jerash contains impressive Roman ruins, old streets, theaters, columns, and temples. It is a great destination for students who love history.',
    ),
    PlaceModel(
      id: 5,
      title: 'Aqaba Beach',
      city: 'Aqaba',
      category: 'Sea',
      assetImage: 'assets/images/logo.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Akaba%202020.jpg',
      mapUrl: 'https://maps.google.com/?q=Aqaba+Jordan',
      rating: 4.5,
      description:
          'Aqaba is Jordan’s coastal city on the Red Sea. It is known for beaches, diving, coral reefs, restaurants, and warm weather.',
    ),
    PlaceModel(
      id: 6,
      title: 'Ajloun Castle',
      city: 'Ajloun',
      category: 'Historical',
      assetImage: 'assets/images/logo.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Ajloun%20Castle.jpg',
      mapUrl: 'https://maps.google.com/?q=Ajloun+Castle+Jordan',
      rating: 4.4,
      description:
          'Ajloun Castle is a historical Islamic castle built on a high hill. It gives visitors a great view of the green mountains of northern Jordan.',
    ),
    PlaceModel(
       id: 7,
      title: 'Dana Biosphere Reserve',
      city: 'Tafila',
      category: 'Nature',
      assetImage: 'assets/images/logo.png',
      networkImage: 'https://commons.wikimedia.org/wiki/Special:FilePath/Dana%20Biosphere%20Reserve.jpg',
      mapUrl: 'https://maps.google.com/?q=Dana+Biosphere+Reserve+Jordan',
      rating: 4.6,
      description:
          'Dana Biosphere Reserve is a beautiful natural area in Jordan. It is known for mountains, hiking trails, wildlife, and amazing views.',
    ),
  ];

  List<CategoryModel> get categories => List.unmodifiable(_categories);

  List<PlaceModel> get allPlaces => List.unmodifiable(_places);

  List<PlaceModel> get savedPlaces =>
      _places.where((place) => place.isSaved).toList();

  List<PlaceModel> filterPlaces({
    required String category,
    required String searchText,
  }) {
    return _places.where((place) {
      final categoryMatches = category == 'All' || place.category == category;
      final searchMatches =
          searchText.trim().isEmpty || place.matchesSearch(searchText);
      return categoryMatches && searchMatches;
    }).toList();
  }

  void toggleSaved(PlaceModel place) {
    place.isSaved = !place.isSaved;
  }

  PlaceModel? findById(int id) {
    for (final place in _places) {
      if (place.id == id) {
        return place;
      }
    }
    return null;
  }
}
