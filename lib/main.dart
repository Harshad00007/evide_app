import 'dart:convert';
import 'package:evide_app/screens/stop_lis_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'models/stop.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final data = await rootBundle.loadString("assets/mock/stops.json");
  final List<dynamic> jsonResult = json.decode(data);
  final stops = jsonResult.map((e) => Stop.fromJson(e)).toList();

  print("Loaded stops: ${stops.map((s) => s.name).toList()}");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Evide App",
      home: StopListScreen(),
    );
  }
}
