class Timeslot {
  final DateTime startTime;
  final DateTime endTime;
  final bool isBooked;
  final List<DateTime> slots;

  Timeslot({
    required this.startTime,
    required this.endTime,
    required this.isBooked,
    required this.slots,
  });

  factory Timeslot.fromJson(Map<String, dynamic> json, DateTime date) {
    final start = convertTimeToDateTime(date, json['start_time']);
    final end = convertTimeToDateTime(date, json['end_time']);
    final slots = List<String>.from(json['slots'])
        .map((slot) => convertTimeToDateTime(date, slot))
        .toList();
    return Timeslot(
      startTime: start,
      endTime: end,
      isBooked: bool.parse(json['is_booked'].toString()),
      slots: slots,
    );
  }
}

DateTime convertTimeToDateTime(DateTime date, String time) {
  String dateString =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $time';
  return DateTime.parse(dateString);
}

class TimeModel {
  TimeCategory? timeCategory;
  List<String>? timeSlots;
  bool isExpanded = false;
  final bool isBooked;

  TimeModel(
      {this.timeCategory,
      this.timeSlots,
      required this.isBooked,
      required this.isExpanded});
  factory TimeModel.fromJson(Map<String, dynamic> json) {
    final timeCategory = TimeCategory(
      startTime: json['start_time'],
      endTime: json['end_time'],
    );

    final timeSlots = json['slots'] == null
        ? List<String>.empty()
        : List<String>.from(json['slots']).toList();
    return TimeModel(
        timeCategory: timeCategory,
        timeSlots: timeSlots,
        isBooked: json['is_booked'],
        isExpanded: false);
  }
}

class TimeCategory {
  final String startTime;
  final String endTime;

  TimeCategory({
    required this.startTime,
    required this.endTime,
  });
}
