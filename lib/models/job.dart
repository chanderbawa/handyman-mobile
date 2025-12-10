class Job {
  final int id;
  final int userId;
  final int locationId;
  final String jobType;
  final String description;
  final double? estimatedSquareFootage;
  final String? severity;
  final double basePrice;
  final double finalPrice;
  final String status;
  final DateTime expiresAt;
  final DateTime createdAt;

  Job({
    required this.id,
    required this.userId,
    required this.locationId,
    required this.jobType,
    required this.description,
    this.estimatedSquareFootage,
    this.severity,
    required this.basePrice,
    required this.finalPrice,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      userId: json['user_id'],
      locationId: json['location_id'],
      jobType: json['job_type'],
      description: json['description'],
      estimatedSquareFootage: json['estimated_square_footage']?.toDouble(),
      severity: json['severity'],
      basePrice: json['base_price'].toDouble(),
      finalPrice: json['final_price'].toDouble(),
      status: json['status'],
      expiresAt: DateTime.parse(json['expires_at']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class JobCard {
  final int id;
  final String jobType;
  final String description;
  final double finalPrice;
  final double distanceKm;
  final String address;
  final double? estimatedSquareFootage;
  final String? severity;
  final String expiresIn;
  final double latitude;
  final double longitude;

  JobCard({
    required this.id,
    required this.jobType,
    required this.description,
    required this.finalPrice,
    required this.distanceKm,
    required this.address,
    this.estimatedSquareFootage,
    this.severity,
    required this.expiresIn,
    required this.latitude,
    required this.longitude,
  });

  factory JobCard.fromJson(Map<String, dynamic> json) {
    return JobCard(
      id: json['id'],
      jobType: json['job_type'],
      description: json['description'],
      finalPrice: json['final_price'].toDouble(),
      distanceKm: json['distance_km'].toDouble(),
      address: json['address'],
      estimatedSquareFootage: json['estimated_square_footage']?.toDouble(),
      severity: json['severity'],
      expiresIn: json['expires_in'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
    );
  }

  String get jobTypeIcon {
    switch (jobType) {
      case 'SNOW_REMOVAL':
        return '❄️';
      case 'LAWN_MOWING':
        return '🌱';
      case 'HANDYMAN':
        return '🔨';
      case 'PLUMBING':
        return '🔧';
      case 'ELECTRICAL':
        return '⚡';
      default:
        return '🏠';
    }
  }

  String get jobTypeDisplay {
    return jobType.replaceAll('_', ' ');
  }
}
