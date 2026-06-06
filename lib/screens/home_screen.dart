import 'package:flutter/material.dart';

import '../controllers/place_controller.dart';
import '../models/place_model.dart';
import '../widgets/place_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final PlaceController controller;

  const HomeScreen({
    super.key,
    required this.controller,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void openDetails(PlaceModel place) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(
          place: place,
          controller: widget.controller,
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final featuredPlaces = widget.controller.allPlaces.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jordan Trips Guide'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              'assets/images/logo.png',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Explore Jordan',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Find historical, nature, sea, and adventure places in Jordan.',
            style: TextStyle(fontSize: 15),
          ),
          const SizedBox(height: 20),
          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.controller.categories.length,
              itemBuilder: (context, index) {
                final category = widget.controller.categories[index];
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  child: Chip(
                    avatar: const Icon(Icons.place, size: 18),
                    label: Text(category.name),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Featured Places',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...featuredPlaces.map(
            (place) => PlaceCard(
              place: place,
              onTap: () => openDetails(place),
              onSaveTap: () {
                setState(() {
                  widget.controller.toggleSaved(place);
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
