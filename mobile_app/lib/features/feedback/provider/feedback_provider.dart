import 'package:flutter/material.dart';

import '../model/create_feedback_request.dart';
import '../model/feedback_model.dart';
import '../service/feedback_service.dart';

class FeedbackProvider extends ChangeNotifier {
  final FeedbackService _service = FeedbackService();

  FeedbackModel? feedback;

  Future<void> submitFeedback({
    required int orderId,
    required int rating,
    required String comment,
  }) async {
    feedback = await _service.createFeedback(
      CreateFeedbackRequest(orderId: orderId, rating: rating, comment: comment),
    );

    notifyListeners();
  }
}
