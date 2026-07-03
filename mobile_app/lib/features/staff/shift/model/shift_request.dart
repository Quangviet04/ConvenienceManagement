class OpenShiftRequest {
  final int staffId;
  final double startingCash;

  OpenShiftRequest({required this.staffId, required this.startingCash});

  Map<String, dynamic> toJson() {
    return {"staffId": staffId, "startingCash": startingCash};
  }
}

class CloseShiftRequest {
  final int shiftId;
  final double endingCash;

  CloseShiftRequest({required this.shiftId, required this.endingCash});

  Map<String, dynamic> toJson() {
    return {"shiftId": shiftId, "endingCash": endingCash};
  }
}
