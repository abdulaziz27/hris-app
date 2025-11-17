import 'dart:convert';

class CheckInOutRequestModel {
    final String? latitude;
    final String? longitude;
    final int? locationId;

    CheckInOutRequestModel({
        this.latitude,
        this.longitude,
        this.locationId,
    });

    factory CheckInOutRequestModel.fromJson(String str) => CheckInOutRequestModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory CheckInOutRequestModel.fromMap(Map<String, dynamic> json) => CheckInOutRequestModel(
        latitude: json["latitude"],
        longitude: json["longitude"],
        locationId: json["location_id"],
    );

    Map<String, dynamic> toMap() => {
        "latitude": latitude,
        "longitude": longitude,
        if (locationId != null) "location_id": locationId,
    };
}
