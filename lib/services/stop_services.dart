import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/stop.dart';


Future<List<Stop>> loadStops() async {
  final raw = await rootBundle.loadString("assets/mock/stops.json");
  final List<dynamic> data = json.decode(raw);
  return data.map((e) => Stop.fromJson(e)).toList();
}
