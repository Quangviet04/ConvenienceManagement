import '../../../core/network/api_client.dart';
import '../model/voucher_model.dart';

class VoucherService {
  Future<List<VoucherModel>> getVouchers() async {
    final response = await ApiClient.dio.get("/vouchers");

    return (response.data as List)
        .map((e) => VoucherModel.fromJson(e))
        .toList();
  }
}
