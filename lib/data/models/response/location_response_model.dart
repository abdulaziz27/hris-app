import 'dart:convert';

class LocationResponseModel {
  final List<Location>? locations;

  LocationResponseModel({
    this.locations,
  });

  factory LocationResponseModel.fromJson(String str) =>
      LocationResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LocationResponseModel.fromMap(Map<String, dynamic> json) =>
      LocationResponseModel(
        locations: json["locations"] == null
            ? null
            : List<Location>.from(
                json["locations"].map((x) => Location.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "locations": locations == null
            ? null
            : List<dynamic>.from(locations!.map((x) => x.toMap())),
      };
}

class Location {
  final int? id;
  final String? name;
  final String? latitude;
  final String? longitude;
  final String? radiusKm;
  final bool? isActive;
  final String? attendanceType;
  final String? address;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Location({
    this.id,
    this.name,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.isActive,
    this.attendanceType,
    this.address,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory Location.fromJson(String str) => Location.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Location.fromMap(Map<String, dynamic> json) => Location(
        id: json["id"],
        name: json["name"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        radiusKm: json["radius_km"],
        isActive: json["is_active"],
        attendanceType: json["attendance_type"],
        address: json["address"],
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "latitude": latitude,
        "longitude": longitude,
        "radius_km": radiusKm,
        "is_active": isActive,
        "attendance_type": attendanceType,
        "address": address,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

