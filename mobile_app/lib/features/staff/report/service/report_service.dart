import 'package:mobile_app/core/network/api_client.dart';

import '../model/report_request.dart';
import '../model/report_response.dart';

class ReportService {
  Future<ReportResponse> createReport(ReportRequest request) async {
    final response = await ApiClient.dio.post(
      "/staff/report",
      data: request.toJson(),
    );

    return ReportResponse.fromJson(response.data);
  }
}
