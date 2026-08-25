class ReviewModel {
  final String id;
  final String exchangeId;
  final String reviewerId;
  final String reviewerName;
  final String recipientId;
  final double rating; // 1 to 5 stars
  final String comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.exchangeId,
    required this.reviewerId,
    required this.reviewerName,
    required this.recipientId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}
