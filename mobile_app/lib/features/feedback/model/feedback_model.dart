class FeedbackModel {
  final int feedbackId;
  final int orderId;
  final int rating;
  final String comment;

  FeedbackModel({
    required this.feedbackId,
    required this.orderId,
    required this.rating,
    required this.comment,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      feedbackId: json["feedbackId"],
      orderId: json["orderId"],
      rating: json["rating"],
      comment: json["comment"],
    );
  }
}
