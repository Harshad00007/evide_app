
# evide Take-Home Assignment – Flutter Developer Intern

This is my submission for the **Evide – Smart Bus Tracking Internship Take-Home Assignment**.  
The app demonstrates a simple **list/detail UI**, **local JSON loading**, **favorites persistence**, and **search functionality**.

---
 # Features Implemented
- ✅ Load stops from local JSON (`assets/mock/stops.json`)
- ✅ Display list of stops (name + ETA from `"time difference"`)
- ✅ Detail screen with name, latitude, longitude, ETA, and stop time (if available)
- ✅ Favorite toggle, persisted across restarts using `shared_preferences`
- ✅ Search/filter stops by name
- ✅ Clean project structure with separate files

---

# Project Structure
lib/
├─ main.dart
├─ models/
│ └─ stop.dart
├─ screens/
│ ├─ stop_list_screen.dart
│ └─ stop_detail_screen.dart
├─ widgets/
│ └─ stop_tile.dart
├─ services/
│ └─ favorites_service.dart
assets/
└─ mock/
└─ stops.json


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
