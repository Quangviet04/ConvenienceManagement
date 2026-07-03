import '../../../core/network/api_client.dart';
import '../model/create_feedback_request.dart';
import '../model/feedback_model.dart';

class FeedbackService {
  Future<FeedbackModel> createFeedback(CreateFeedbackRequest request) async {
    final response = await ApiClient.dio.post(
      "/feedbacks",
      data: request.toJson(),
    );

    return FeedbackModel.fromJson(response.data);
  }

  Future<FeedbackModel> getFeedback(int orderId) async {
    final response = await ApiClient.dio.get("/feedbacks/order/$orderId");

    return FeedbackModel.fromJson(response.data);
  }
}
