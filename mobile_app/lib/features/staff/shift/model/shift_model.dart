class ShiftModel {
  final int shiftId;
  final int staffId;

  final String checkInTime;
  final String? checkOutTime;

  final double startingCash;
  final double? endingCash;

  ShiftModel({
    required this.shiftId,
    required this.staffId,
    required this.checkInTime,
    this.checkOutTime,
    required this.startingCash,
    this.endingCash,
  });

  factory ShiftModel.fromJson(Map<String, dynamic> json) {
    return ShiftModel(
      shiftId: json["shiftId"],
      staffId: json["staffId"],
      checkInTime: json["checkInTime"],
      checkOutTime: json["checkOutTime"],
      startingCash: (json["startingCash"] as num).toDouble(),
      endingCash: json["endingCash"] == null
          ? null
          : (json["endingCash"] as num).toDouble(),
    );
  }
}
