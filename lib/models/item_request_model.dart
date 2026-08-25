enum RequestApplicationStatus { pending, approved, rejected }

class ItemRequestModel {
  final String id;
  final String itemId;
  final String itemTitle;
  final String requesterId;
  final String requesterName;
  final String requesterPhone;
  final double requesterRating;
  final String reason;
  final bool antiResellAgreed;
  final RequestApplicationStatus status;
  final DateTime createdAt;

  const ItemRequestModel({
    required this.id,
    required this.itemId,
    required this.itemTitle,
    required this.requesterId,
    required this.requesterName,
    required this.requesterPhone,
    this.requesterRating = 5.0,
    required this.reason,
    required this.antiResellAgreed,
    this.status = RequestApplicationStatus.pending,
    required this.createdAt,
  });

  ItemRequestModel copyWith({
    String? id,
    String? itemId,
    String? itemTitle,
    String? requesterId,
    String? requesterName,
    String? requesterPhone,
    double? requesterRating,
    String? reason,
    bool? antiResellAgreed,
    RequestApplicationStatus? status,
    DateTime? createdAt,
  }) {
    return ItemRequestModel(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      itemTitle: itemTitle ?? this.itemTitle,
      requesterId: requesterId ?? this.requesterId,
      requesterName: requesterName ?? this.requesterName,
      requesterPhone: requesterPhone ?? this.requesterPhone,
      requesterRating: requesterRating ?? this.requesterRating,
      reason: reason ?? this.reason,
      antiResellAgreed: antiResellAgreed ?? this.antiResellAgreed,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
