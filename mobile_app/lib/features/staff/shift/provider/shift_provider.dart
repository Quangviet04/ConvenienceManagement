import 'package:flutter/material.dart';

import '../model/shift_model.dart';
import '../model/shift_request.dart';
import '../service/shift_service.dart';

class ShiftProvider extends ChangeNotifier {
  final ShiftService _service = ShiftService();

  bool isLoading = false;

  ShiftModel? currentShift;

  List<ShiftModel> histories = [];

  Future<void> openShift(double cash) async {
    isLoading = true;

    notifyListeners();

    currentShift = await _service.openShift(
      OpenShiftRequest(staffId: 2, startingCash: cash),
    );

    await loadHistory();

    isLoading = false;

    notifyListeners();
  }

  Future<void> closeShift(double cash) async {
    if (currentShift == null) {
      return;
    }

    isLoading = true;

    notifyListeners();

    currentShift = await _service.closeShift(
      CloseShiftRequest(shiftId: currentShift!.shiftId, endingCash: cash),
    );

    await loadHistory();

    isLoading = false;

    notifyListeners();
  }

  Future<void> loadHistory() async {
    histories = await _service.history(2);
  }
}
