enum BadgeLevel {
  bronze('Bronze', 'New Contributor', 5),
  silver('Silver', 'Active Contributor', 10),
  gold('Gold', 'Trusted Contributor', 25),
  platinum('Platinum', 'Community Champion', 50);

  final String label;
  final String title;
  final int minDonations;

  const BadgeLevel(this.label, this.title, this.minDonations);

  static BadgeLevel getLevel(int count) {
    if (count >= 50) return BadgeLevel.platinum;
    if (count >= 25) return BadgeLevel.gold;
    if (count >= 10) return BadgeLevel.silver;
    if (count >= 5) return BadgeLevel.bronze;
    return BadgeLevel.bronze;
  }
}

class UserModel {
  final String id;
  final String name;
  final String phone;
  final String district;
  final String city;
  final bool isPhoneVerified;
  final int itemsDonated;
  final int itemsRequested;
  final double rating;
  final int reviewCount;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.district,
    required this.city,
    this.isPhoneVerified = false,
    this.itemsDonated = 0,
    this.itemsRequested = 0,
    this.rating = 5.0,
    this.reviewCount = 0,
    this.avatarUrl,
  });

  BadgeLevel get badgeLevel => BadgeLevel.getLevel(itemsDonated);

  UserModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? district,
    String? city,
    bool? isPhoneVerified,
    int? itemsDonated,
    int? itemsRequested,
    double? rating,
    int? reviewCount,
    String? avatarUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      district: district ?? this.district,
      city: city ?? this.city,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      itemsDonated: itemsDonated ?? this.itemsDonated,
      itemsRequested: itemsRequested ?? this.itemsRequested,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
