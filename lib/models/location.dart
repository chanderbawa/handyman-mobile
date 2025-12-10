class LocationModel {
  final int id;
  final int userId;
  final String streetAddress;
  final String city;
  final String state;
  final String zipCode;
  final double latitude;
  final double longitude;

  LocationModel({
    required this.id,
    required this.userId,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.latitude,
    required this.longitude,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'],
      userId: json['user_id'],
      streetAddress: json['address_line1'] ?? json['street_address'] ?? '',  // Support both field names
      city: json['city'],
      state: json['state'],
      zipCode: json['zip_code'],
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
    );
  }

  String get fullAddress => '$streetAddress, $city, $state $zipCode';
}

class LocationCreate {
  final int userId;
  final String streetAddress;
  final String city;
  final String state;
  final String zipCode;
  final double latitude;
  final double longitude;

  LocationCreate({
    required this.userId,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'address_line1': streetAddress,  // Backend uses address_line1
        'city': city,
        'state': state,
        'zip_code': zipCode,
        'latitude': latitude,
        'longitude': longitude,
      };
}
