import 'package:mobile_app/core/network/api_client.dart';

import '../model/shift_model.dart';
import '../model/shift_request.dart';

class ShiftService {
  Future<ShiftModel> openShift(OpenShiftRequest request) async {
    final response = await ApiClient.dio.post(
      "/staff/shifts/open",
      data: request.toJson(),
    );

    return ShiftModel.fromJson(response.data);
  }

  Future<ShiftModel> closeShift(CloseShiftRequest request) async {
    final response = await ApiClient.dio.post(
      "/staff/shifts/close",
      data: request.toJson(),
    );

    return ShiftModel.fromJson(response.data);
  }

  Future<List<ShiftModel>> history(int staffId) async {
    final response = await ApiClient.dio.get("/staff/shifts/$staffId");

    return (response.data as List).map((e) => ShiftModel.fromJson(e)).toList();
  }
}
