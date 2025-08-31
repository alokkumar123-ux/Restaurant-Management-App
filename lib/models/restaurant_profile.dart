class RestaurantProfile {
  final String name;
  final String tagline;
  final String email;
  final String address;
  final String openingHours;
  final String owername;
  final String? logoUrl;

  RestaurantProfile({
    required this.name,
    required this.tagline,
    required this.email,
    required this.address,
    required this.openingHours,
    this.logoUrl,
    required this.owername
  });

  factory RestaurantProfile.fromJson(Map<String, dynamic> json) {
    return RestaurantProfile(
      name: json['name'] ?? '',
      tagline: json['tagline'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      openingHours: json['openingHours'] ?? '',
      logoUrl: json['logoUrl'],
      owername: json['owner']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'tagline': tagline,
      'email': email,
      'address': address,
      'openingHours': openingHours,
      'logoUrl': logoUrl,
    };
  }

  RestaurantProfile copyWith({
    String? name,
    String? tagline,
    String? email,
    String? phone,
    String? address,
    String? website,
    String? openingHours,
    String? cuisine,
    double? rating,
    int? totalReviews,
    String? established,
    String? owner,
    String? licenseNumber,
    String? taxId,
    String? logoUrl,
    List<String>? images,
    Map<String, dynamic>? additionalInfo,
  }) {
    return RestaurantProfile(
      name: name ?? this.name,
      tagline: tagline ?? this.tagline,
      email: email ?? this.email,
      address: address ?? this.address,
      openingHours: openingHours ?? this.openingHours,
      logoUrl: logoUrl ?? this.logoUrl,
      owername: owername
    );
  }

  // Mock data for development
  static RestaurantProfile get mockData {
    return RestaurantProfile(
      name: 'Zestics Restaurant',
      tagline: 'Delicious Food, Great Service',
      email: 'info@zestics.com',
      address: '123 Main Street, Downtown, City, State 12345',
      openingHours: 'Mon-Sun: 11:00 AM - 10:00 PM',
      owername: 'ALOK'
    );
  }
}
