import 'package:flutter/material.dart';

import '../controllers/place_controller.dart';
import '../models/place_model.dart';
import '../widgets/place_card.dart';
import 'details_screen.dart';

class SavedScreen extends StatefulWidget {
  final PlaceController controller;

  const SavedScreen({
    super.key,
    required this.controller,
  });

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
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
    final saved = widget.controller.savedPlaces;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Places'),
      ),
      body: saved.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No saved places yet. Open any place and press Save.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(18),
              itemCount: saved.length,
              itemBuilder: (context, index) {
                final place = saved[index];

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
    );
  }
}
