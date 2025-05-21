import 'dart:convert';

DashboardModel dashboardModelFromJson(String str) => DashboardModel.fromJson(json.decode(str));
class DashboardModel {
  String code;
  String status;
  String message;
  dynamic data;

  DashboardModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json["data"]!=null ? Data.fromJson(json["data"]) : null,
  );

}

class Data {
  YEarning todayEarning;
  YEarning weeklyEarning;
  int unread_notification;
  List<OngoingBooking> ongoingBookings;
  List<Field> fields;
  List<UpcomingEvent> upcomingEvents;
  List<OngoingBooking> todayBookings;

  Data({
    required this.todayEarning,
    required this.weeklyEarning,
    required this.ongoingBookings,
    required this.unread_notification,
    required this.fields,
    required this.upcomingEvents,
    required this.todayBookings,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    todayEarning: YEarning.fromJson(json["today_earning"]),
    weeklyEarning: YEarning.fromJson(json["weekly_earning"]),
    unread_notification:int.parse(json['unread_notification'].toString()),
    ongoingBookings: List<OngoingBooking>.from(json["ongoing_bookings"].map((x) => OngoingBooking.fromJson(x))),
    fields: List<Field>.from(json["fields"].map((x) => Field.fromJson(x))),
    upcomingEvents: List<UpcomingEvent>.from(json["upcoming_events"].map((x) => UpcomingEvent.fromJson(x))),
    todayBookings: List<OngoingBooking>.from(json["today_bookings"].map((x) => OngoingBooking.fromJson(x))),
  );

}

class Field {
  int id;
  int vendorId;
  String fieldName;
  String address;
  double lat;
  double lng;
  double hourlyRate;
  String fieldLink;
  String fieldOwner;
  int isActive;
  DateTime? deletedAt;
  DateTime createdAt;
  DateTime updatedAt;
  String? image;

  Field({
    required this.id,
    required this.vendorId,
    required this.fieldName,
    required this.address,
    required this.lat,
    required this.lng,
    required this.hourlyRate,
    required this.fieldLink,
    required this.fieldOwner,
    required this.isActive,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
  });

  factory Field.fromJson(Map<String, dynamic> json) => Field(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    fieldName: json["field_name"],
    address: json["address"],
    lat: double.parse(json["lat"].toString()),
    lng: double.parse(json["lng"].toString()),
    hourlyRate: double.parse(json["hourly_rate"].toString()),
    fieldLink: json["field_link"],
    fieldOwner: json["field_owner"],
    isActive: int.parse(json["is_active"].toString()),
    deletedAt: json['deleted_at']!=null?DateTime.parse(json["deleted_at"]):null,
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    image: json["image"],
  );

}

class OngoingBooking {
  int id;
  String bookingId;
  int fieldId;
  DateTime bookingDate;
  String startTime;
  String endTime;
  String fieldName;
  String? name;
  String? userProfile;
  String? fieldImage;
  String? teamTitle;

  OngoingBooking({
    required this.id,
    required this.bookingId,
    required this.fieldId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.fieldName,
    this.name,
    this.userProfile,
    this.fieldImage,
    this.teamTitle
  });

  factory OngoingBooking.fromJson(Map<String, dynamic> json) => OngoingBooking(
    id: int.parse(json["id"].toString()),
    bookingId: json["booking_id"],
    fieldId: int.parse(json["field_id"].toString()),
    bookingDate: DateTime.parse(json["booking_date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    fieldName: json["field_name"],
    name: json["name"]??"",
    userProfile: json["user_profile"]??"",
    fieldImage: json['field_image']??"",
    teamTitle: json['team_title']??""
  );
}

class YEarning {
  int totalEarning;
  int bookingCount;
  double hourTotal;

  YEarning({
    required this.totalEarning,
    required this.bookingCount,
    required this.hourTotal,
  });

  factory YEarning.fromJson(Map<String, dynamic> json) => YEarning(
    totalEarning: int.parse(json["total_earning"].toString()),
    bookingCount: int.parse(json["booking_count"].toString()),
    hourTotal: double.parse(json["hour_total"].toString()),
  );

}

class UpcomingEvent {
  int id;
  int vendorId;
  int fieldId;
  String eventTitle;
  String mobile;
  DateTime startDate;
  String startTime;
  DateTime endDate;
  String endTime;
  String description;
  String image;
  int maxParticipation;
  double eventFee;
  DateTime? eventDeadline;
  int isActive;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime? deletedAt;

  UpcomingEvent({
    required this.id,
    required this.vendorId,
    required this.fieldId,
    required this.eventTitle,
    required this.mobile,
    required this.startDate,
    required this.startTime,
    required this.endDate,
    required this.endTime,
    required this.description,
    required this.image,
    required this.maxParticipation,
    required this.eventFee,
    required this.eventDeadline,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  factory UpcomingEvent.fromJson(Map<String, dynamic> json) => UpcomingEvent(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    fieldId: int.parse(json["field_id"].toString()),
    eventTitle: json["event_title"],
    mobile: json["mobile"],
    startDate: DateTime.parse(json["start_date"]),
    startTime: json["start_time"],
    endDate: DateTime.parse(json["end_date"]),
    endTime: json["end_time"],
    description: json["description"],
    image: json["image"],
    maxParticipation: int.parse(json["max_participation"].toString()),
    eventFee: double.parse(json["event_fee"].toString()),
    eventDeadline: DateTime.parse(json["event_deadline"]),
    isActive: int.parse(json["is_active"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"]!=null?DateTime.parse(jsonEncode(['deleted_at'])):null,
  );

}
