import 'package:flutter/material.dart';
import '../models/stop.dart';

class StopTile extends StatelessWidget {
  final Stop stop;
  final bool isFavorite;
  final VoidCallback onTap;

  const StopTile({
    super.key,
    required this.stop,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(stop.name),
      subtitle: Text("ETA: ${stop.timeDifference} mins"),
      trailing: Icon(
        isFavorite ? Icons.star : Icons.star_border,
        color: isFavorite ? Colors.yellow : null,
      ),
      onTap: onTap,
    );
  }
}
