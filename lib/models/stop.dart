class Stop {
  final String name;
  final double latitude;
  final double longitude;
  final String? stopTime;
  final int timeDifference;

  Stop({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.stopTime,
    required this.timeDifference,
  });


  factory Stop.fromJson(Map<String, dynamic> json) {
    return Stop(
      name: json['stop name'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      stopTime: json['stopTime'] != null && json['stopTime'].toString().isNotEmpty
          ? json['stopTime'].toString()
          : null,
      timeDifference: (json['time difference'] as num).toInt(),
    );
  }


  Map<String, dynamic> toJson() {
    return {
      "stop name": name,
      "latitude": latitude,
      "longitude": longitude,
      "stopTime": stopTime ?? "",
      "time difference": timeDifference,
    };
  }
}
