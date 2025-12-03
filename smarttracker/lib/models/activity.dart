class Activity {
  final String id;
  final double lat;
  final double lng;
  final String timestamp;
  final String imageBase64;

  Activity({
    required this.id,
    required this.lat,
    required this.lng,
    required this.timestamp,
    required this.imageBase64,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "latitude": lat,
    "longitude": lng,
    "timestamp": timestamp,
    "imageBase64": imageBase64,
  };

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    lat: json["latitude"],
    lng: json["longitude"],
    timestamp: json["timestamp"],
    imageBase64: json["imageBase64"],
  );
}
