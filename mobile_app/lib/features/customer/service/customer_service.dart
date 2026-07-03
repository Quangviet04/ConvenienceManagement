import '../../../core/network/api_client.dart';
import '../model/loyalty_model.dart';

class CustomerService {
  Future<LoyaltyModel> getLoyalty(int customerId) async {
    final response = await ApiClient.dio.get("/customers/$customerId/loyalty");

    return LoyaltyModel.fromJson(response.data);
  }
}
