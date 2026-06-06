import 'package:flutter/material.dart';

import '../controllers/place_controller.dart';
import '../models/place_model.dart';
import '../widgets/place_card.dart';
import 'details_screen.dart';

class PlacesScreen extends StatefulWidget {
  final PlaceController controller;

  const PlacesScreen({
    super.key,
    required this.controller,
  });

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  String selectedCategory = 'All';
  String searchText = '';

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
    final places = widget.controller.filterPlaces(
      category: selectedCategory,
      searchText: searchText,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Places'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Search by name, city, or category',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: InputDecoration(
                labelText: 'Filter by category',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: widget.controller.categories
                  .map(
                    (category) => DropdownMenuItem(
                      value: category.name,
                      child: Text(category.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value ?? 'All';
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: places.isEmpty
                  ? const Center(
                      child: Text('No places found'),
                    )
                  : ListView.builder(
                      itemCount: places.length,
                      itemBuilder: (context, index) {
                        final place = places[index];
                        return PlaceCard(
                          place: place,
                          onTap: () => openDetails(place),
                          onSaveTap: () {
                            setState(() {
                              widget.controller.toggleSaved(place);
                            });
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
