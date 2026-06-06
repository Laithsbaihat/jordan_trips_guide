import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/place_controller.dart';
import '../models/place_model.dart';

class DetailsScreen extends StatefulWidget {
  final PlaceModel place;
  final PlaceController controller;

  const DetailsScreen({
    super.key,
    required this.place,
    required this.controller,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  Future<void> openMap() async {
    final uri = Uri.parse(widget.place.mapUrl);

    final opened = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the location link'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;

    return Scaffold(
      appBar: AppBar(
        title: Text(place.title),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                widget.controller.toggleSaved(place);
              });
            },
            icon: Icon(
              place.isSaved ? Icons.bookmark : Icons.bookmark_border,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              place.networkImage,
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  place.assetImage,
                  height: 230,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Text(
            place.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text('${place.city} • ${place.category}'),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star),
              const SizedBox(width: 6),
              Text(
                place.rating.toString(),
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            place.description,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: openMap,
            icon: const Icon(Icons.map),
            label: const Text('Open Location'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              setState(() {
                widget.controller.toggleSaved(place);
              });
            },
            icon: Icon(
              place.isSaved ? Icons.bookmark_remove : Icons.bookmark_add,
            ),
            label: Text(
              place.isSaved ? 'Remove from Saved' : 'Save Place',
            ),
          ),
        ],
      ),
    );
  }
}
