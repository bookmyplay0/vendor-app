import 'dart:convert';

class TimeModel {
  final DateTime date;
  List<int> unavailableIndices = [];
  TimeModel({
    required this.date,
    required this.unavailableIndices,
  });
}

class TimeRangeData {
  final String date;
  final List<TimeSlot> timeslots;

  TimeRangeData({required this.date, required this.timeslots});

  factory TimeRangeData.fromJson(Map<String, dynamic> json) {
    return TimeRangeData(
      date: json['date'],
      timeslots: List<TimeSlot>.from(
          json['timeslots'].map((x) => TimeSlot.fromJson(x))),
    );
  }
}

class TimeSlot {
  final String timeslot;
  final bool isBooked;
  final List<DateTime> ranges;

  TimeSlot(
      {required this.timeslot, required this.isBooked, required this.ranges});

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      timeslot: json['timeslot'],
      isBooked: bool.parse(json['is_booked'].toString()),
      ranges: List<DateTime>.from(json['ranges'].map((x) => DateTime.parse(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timeslot': timeslot,
      'is_booked': isBooked,
      'ranges': ranges.map((x) => x.toIso8601String()).toList(),
    };
  }
}

//GET ALL DEFAULT TIME SLOTS
DefaultTimeSlot defaultTimeSlotFromJson(String str) => DefaultTimeSlot.fromJson(json.decode(str));
String defaultTimeSlotToJson(DefaultTimeSlot data) => json.encode(data.toJson());
class DefaultTimeSlot {
  String code;
  String status;
  String message;
  Datum data;

  DefaultTimeSlot({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory DefaultTimeSlot.fromJson(Map<String, dynamic> json) => DefaultTimeSlot(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: Datum.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class Datum {
  List<Timeslot> defaultTimeslots;
  List<CustomDate> customDates;

  Datum({
    required this.defaultTimeslots,
    required this.customDates,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    defaultTimeslots: List<Timeslot>.from(json["default_timeslots"].map((x) => Timeslot.fromJson(x))),
    customDates: List<CustomDate>.from(json["custom_dates"].map((x) => CustomDate.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "default_timeslots": List<dynamic>.from(defaultTimeslots.map((x) => x.toJson())),
    "custom_dates": List<dynamic>.from(customDates.map((x) => x.toJson())),
  };
}

class CustomDate {
  DateTime date;
  List<Timeslot> timeslots;

  CustomDate({
    required this.date,
    required this.timeslots,
  });

  factory CustomDate.fromJson(Map<String, dynamic> json) => CustomDate(
    date: DateTime.parse(json["date"]),
    timeslots: List<Timeslot>.from(json["timeslots"].map((x) => Timeslot.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "timeslots": List<dynamic>.from(timeslots.map((x) => x.toJson())),
  };
}

class Timeslot {
  int id;
  int fieldId;
  DateTime date;
  String startTime;
  String endTime;
  DateTime createdAt;
  DateTime updatedAt;

  Timeslot({
    required this.id,
    required this.fieldId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Timeslot.fromJson(Map<String, dynamic> json) => Timeslot(
    id: int.parse(json["id"].toString()),
    fieldId: int.parse(json["field_id"].toString()),
    date: DateTime.parse(json["date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "field_id": fieldId,
    "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

//ADD A DEFAULT TIME SLOT
AddDefaultTimeSlot addDefaultTimeSlotFromJson(String str) => AddDefaultTimeSlot.fromJson(json.decode(str));
String addDefaultTimeSlotToJson(AddDefaultTimeSlot data) => json.encode(data.toJson());
class AddDefaultTimeSlot {
  String code;
  String status;
  String message;
  List<Data> data;

  AddDefaultTimeSlot({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddDefaultTimeSlot.fromJson(Map<String, dynamic> json) => AddDefaultTimeSlot(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Data {
  int id;
  int fieldId;
  DateTime date;
  String startTime;
  String endTime;
  DateTime createdAt;
  DateTime updatedAt;

  Data({
    required this.id,
    required this.fieldId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: int.parse(json["id"].toString()),
    fieldId: int.parse(json["field_id"].toString()),
    date: DateTime.parse(json["date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "field_id": fieldId,
    "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}


//DELETE DEFAULT TIME SLOT
DeleteDefaultTimeSlot deleteDefaultTimeSlotFromJson(String str) =>
    DeleteDefaultTimeSlot.fromJson(json.decode(str));
String deleteDefaultTimeSlotToJson(DeleteDefaultTimeSlot data) =>
    json.encode(data.toJson());

class DeleteDefaultTimeSlot {
  String code;
  String status;
  String message;
  dynamic data;

  DeleteDefaultTimeSlot({
    required this.code,
    required this.status,
    required this.message,
    this.data,
  });

  factory DeleteDefaultTimeSlot.fromJson(Map<String, dynamic> json) =>
      DeleteDefaultTimeSlot(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": data,
      };
}

//GET ALL CUSTOM TIME SLOTS BY DATE
CustomTimeSlot customTimeSlotFromJson(String str) =>
    CustomTimeSlot.fromJson(json.decode(str));
String customTimeSlotToJson(CustomTimeSlot data) => json.encode(data.toJson());

class CustomTimeSlot {
  String code;
  String status;
  String message;
  List<CustomDatum> data;

  CustomTimeSlot({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory CustomTimeSlot.fromJson(Map<String, dynamic> json) => CustomTimeSlot(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: List<CustomDatum>.from(
            json["data"].map((x) => CustomDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class CustomDatum {
  int id;
  int fieldId;
  DateTime date;
  String startTime;
  String endTime;
  DateTime createdAt;
  DateTime updatedAt;

  CustomDatum({
    required this.id,
    required this.fieldId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CustomDatum.fromJson(Map<String, dynamic> json) => CustomDatum(
        id: int.parse(json["id"].toString()),
        fieldId: int.parse(json["field_id"].toString()),
        date: DateTime.parse(json["date"]),
        startTime: json["start_time"],
        endTime: json["end_time"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "field_id": fieldId,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_time": endTime,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

//ADD A CUSTOM TIME SLOT
AddCustomTimeSlot addCustomTimeSlotFromJson(String str) =>
    AddCustomTimeSlot.fromJson(json.decode(str));
String addCustomTimeSlotToJson(AddCustomTimeSlot data) =>
    json.encode(data.toJson());

class AddCustomTimeSlot {
  String code;
  String status;
  String message;
  List<Data> data;

  AddCustomTimeSlot({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddCustomTimeSlot.fromJson(Map<String, dynamic> json) => AddCustomTimeSlot(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

//DELETE CUSTOM DATE
DeleteCustomDate deleteCustomDateFromJson(String str) => DeleteCustomDate.fromJson(json.decode(str));
String deleteCustomDateToJson(DeleteCustomDate data) => json.encode(data.toJson());
class DeleteCustomDate {
  String code;
  String status;
  String message;
  dynamic data;

  DeleteCustomDate({
    required this.code,
    required this.status,
    required this.message,
    this.data,
  });

  factory DeleteCustomDate.fromJson(Map<String, dynamic> json) => DeleteCustomDate(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json["data"],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data,
  };
}

