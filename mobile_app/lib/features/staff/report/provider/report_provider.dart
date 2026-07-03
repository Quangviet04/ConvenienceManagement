import 'package:flutter/material.dart';

import '../model/report_request.dart';
import '../model/report_response.dart';
import '../service/report_service.dart';

class ReportProvider extends ChangeNotifier {
  final ReportService _service = ReportService();

  bool isLoading = false;

  ReportResponse? report;

  Future<void> submitReport({
    required int productId,
    required int quantity,
    required String reportType,
    required String note,
  }) async {
    isLoading = true;

    notifyListeners();

    report = await _service.createReport(
      ReportRequest(
        storeId: 1,
        staffId: 2,
        productId: productId,
        reportType: reportType,
        quantity: quantity,
        note: note,
      ),
    );

    isLoading = false;

    notifyListeners();
  }
}
