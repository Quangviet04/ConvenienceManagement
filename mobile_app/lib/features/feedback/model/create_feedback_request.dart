class CreateFeedbackRequest {
  final int orderId;
  final int rating;
  final String comment;

  CreateFeedbackRequest({
    required this.orderId,
    required this.rating,
    required this.comment,
  });

  Map<String, dynamic> toJson() {
    return {"orderId": orderId, "rating": rating, "comment": comment};
  }
}
