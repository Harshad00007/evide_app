import 'package:flutter/material.dart';
import '../models/stop.dart';
import '../services/favorites_service.dart';

class StopDetailScreen extends StatefulWidget {
  final Stop stop;
  const StopDetailScreen({super.key, required this.stop});

  @override
  State<StopDetailScreen> createState() => _StopDetailScreenState();
}

class _StopDetailScreenState extends State<StopDetailScreen> {
  bool isFavorite = false;
  final FavoritesService favoritesService = FavoritesService();

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final fav = await favoritesService.isFavorite(widget.stop.name);
    setState(() {
      isFavorite = fav;
    });
  }

  Future<void> toggleFavorite() async {
    await favoritesService.toggleFavorite(widget.stop.name);
    checkFavorite();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.stop.name),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.star : Icons.star_border),
            onPressed: toggleFavorite,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.stop.name,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text("Lat: ${widget.stop.latitude}, Lng: ${widget.stop.longitude}"),
            const SizedBox(height: 8),
            Text("ETA: ${widget.stop.timeDifference} mins"),
            const SizedBox(height: 16),
            Text(widget.stop.stopTime?.isNotEmpty == true
                ? "Stop time: ${widget.stop.stopTime}"
                : "No scheduled time available"),
          ],
        ),
      ),
    );
  }
}
