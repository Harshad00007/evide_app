import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/stop.dart';
import '../services/favorites_service.dart';
import '../widgets/stop_tile.dart';
import 'stop_detail_screen.dart';

class StopListScreen extends StatefulWidget {
  const StopListScreen({super.key});

  @override
  State<StopListScreen> createState() => _StopListScreenState();
}

class _StopListScreenState extends State<StopListScreen> {
  List<Stop> stops = [];
  List<String> favorites = [];
  String query = "";
  final FavoritesService favoritesService = FavoritesService();

  @override
  void initState() {
    super.initState();
    loadStops();
    loadFavorites();
  }

  Future<void> loadStops() async {
    final data = await rootBundle.loadString("assets/mock/stops.json");
    final List<dynamic> jsonResult = json.decode(data);
    setState(() {
      stops = jsonResult.map((e) => Stop.fromJson(e)).toList();
    });
  }

  Future<void> loadFavorites() async {
    final favs = await favoritesService.getFavorites();
    setState(() {
      favorites = favs;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = stops
        .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(centerTitle: true,
        title: const Text("Stops"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search stops...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(50))),
              ),
              onChanged: (val) {
                setState(() {
                  query = val;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final stop = filtered[index];
                final isFav = favorites.contains(stop.name);
                return StopTile(
                  stop: stop,
                  isFavorite: isFav,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StopDetailScreen(stop: stop),
                      ),
                    );
                    loadFavorites();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
