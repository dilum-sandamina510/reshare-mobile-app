enum ItemType { giveAway, request }

enum ItemCondition {
  newCondition('New'),
  good('Good'),
  used('Used');

  final String label;
  const ItemCondition(this.label);
}

enum ItemStatus {
  available('Available'),
  reserved('Reserved'),
  givenAway('Given Away');

  final String label;
  const ItemStatus(this.label);
}

enum PickupMethod {
  directHandover('Direct Handover'),
  courierDelivery('Courier Delivery'),
  pickMeFlash('PickMe Flash / On-Demand');

  final String label;
  const PickupMethod(this.label);
}

class ItemModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final ItemType type;
  final ItemCondition condition;
  final ItemStatus status;
  final String ownerId;
  final String ownerName;
  final String ownerPhone;
  final double ownerRating;
  final String district;
  final String city;
  final List<String> imageUrls;
  final List<PickupMethod> pickupMethods;
  final DateTime createdAt;
  final String? selectedRequesterId;
  final String? requestReason; // For ItemType.request, explains why needed

  const ItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.type,
    required this.condition,
    this.status = ItemStatus.available,
    required this.ownerId,
    required this.ownerName,
    required this.ownerPhone,
    this.ownerRating = 5.0,
    required this.district,
    required this.city,
    required this.imageUrls,
    required this.pickupMethods,
    required this.createdAt,
    this.selectedRequesterId,
    this.requestReason,
  });

  ItemModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    ItemType? type,
    ItemCondition? condition,
    ItemStatus? status,
    String? ownerId,
    String? ownerName,
    String? ownerPhone,
    double? ownerRating,
    String? district,
    String? city,
    List<String>? imageUrls,
    List<PickupMethod>? pickupMethods,
    DateTime? createdAt,
    String? selectedRequesterId,
    String? requestReason,
  }) {
    return ItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      type: type ?? this.type,
      condition: condition ?? this.condition,
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      ownerRating: ownerRating ?? this.ownerRating,
      district: district ?? this.district,
      city: city ?? this.city,
      imageUrls: imageUrls ?? this.imageUrls,
      pickupMethods: pickupMethods ?? this.pickupMethods,
      createdAt: createdAt ?? this.createdAt,
      selectedRequesterId: selectedRequesterId ?? this.selectedRequesterId,
      requestReason: requestReason ?? this.requestReason,
    );
  }
}
