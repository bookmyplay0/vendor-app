import 'dart:convert';

VendorBookingsModel vendorBookingsModelFromJson(String str) => VendorBookingsModel.fromJson(json.decode(str));

String vendorBookingsModelToJson(VendorBookingsModel data) => json.encode(data.toJson());

class VendorBookingsModel {
  String code;
  String status;
  String message;
  dynamic data;

  VendorBookingsModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory VendorBookingsModel.fromJson(Map<String, dynamic> json) => VendorBookingsModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json["data"]!=null ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))) : null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String bookingId;
  DateTime bookingDate;
  String startTime;
  String endTime;
  String status;
  int offlineId;
  DateTime createdAt;
  String fieldName;
  String? userName;
  String? userProfile;
  String? teamName;
  String? teamProfile;
  String? customerName;
  String? customerTeamName;
  String bookingType;

  Datum({
    required this.id,
    required this.bookingId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.offlineId,
    required this.createdAt,
    required this.fieldName,
    this.userName,
    this.userProfile,
    this.teamName,
    this.teamProfile,
    this.customerName,
    this.customerTeamName,
    required this.bookingType
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: int.parse(json["id"].toString()),
    bookingId: json["booking_id"],
    bookingDate: DateTime.parse(json["booking_date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    status: json["status"],
    offlineId: int.parse(json["offline_id"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    fieldName: json["field_name"],
    userName: json["user_name"]??"",
    userProfile: json["user_profile"]??"",
    teamName: json["team_name"]??"",
    teamProfile: json["team_profile"]??"",
    customerName: json["customer_name"]??"",
    customerTeamName: json["customer_team_name"]??"",
    bookingType: json['booking_type']??'user'
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "booking_id": bookingId,
    "booking_date": "${bookingDate.year.toString().padLeft(4, '0')}-${bookingDate.month.toString().padLeft(2, '0')}-${bookingDate.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "status": status,
    "offline_id": offlineId,
    "created_at": createdAt.toIso8601String(),
    "field_name": fieldName,
    "user_name": userName,
    "user_profile": userProfile,
    "team_name": teamName,
    "team_profile": teamProfile,
    "customer_name": customerName,
    "customer_team_name": customerTeamName,
    "booking_type":bookingType
  };
}

BookingDetails bookingDetailsFromJson(String str) => BookingDetails.fromJson(json.decode(str));
String bookingDetailsToJson(BookingDetails data) => json.encode(data.toJson());
class BookingDetails {
  String code;
  String status;
  String message;
  Data data;

  BookingDetails({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory BookingDetails.fromJson(Map<String, dynamic> json) => BookingDetails(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  int id;
  String bookingId;
  int vendorId;
  int fieldId;
  int teamId;
  int userId;
  int opponentTeamId;
  int opponentUserId;
  DateTime bookingDate;
  String startTime;
  String endTime;
  double hourlyFee;
  int bookingDuration;
  double grandTotal;
  double dueTotal;
  double splitAmount;
  double opponentSplitAmount;
  double vendorTotal;
  double adminCommission;
  String status;
  int isChallenge;
  int offlineId;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime? deletedAt;
  String fieldName;
  String address;
  double lat;
  double lng;
  double hourlyRate;
  String fieldImage;
  String statusMessage;
  dynamic user;
  dynamic opponent;
  dynamic offlineBooking;
  dynamic transaction;
  List<EarningSummary> earningSummary;

  Data({
    required this.id,
    required this.bookingId,
    required this.vendorId,
    required this.fieldId,
    required this.teamId,
    required this.userId,
    required this.opponentTeamId,
    required this.opponentUserId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.hourlyFee,
    required this.bookingDuration,
    required this.grandTotal,
    required this.dueTotal,
    required this.splitAmount,
    required this.opponentSplitAmount,
    required this.vendorTotal,
    required this.adminCommission,
    required this.status,
    required this.isChallenge,
    required this.offlineId,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.fieldName,
    required this.address,
    required this.lat,
    required this.lng,
    required this.hourlyRate,
    required this.fieldImage,
    required this.statusMessage,
    this.user,
    this.opponent,
    required this.offlineBooking,
    required this.transaction,
    required this.earningSummary,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: int.parse(json["id"].toString()),
    bookingId: json["booking_id"],
    vendorId: int.parse(json["vendor_id"].toString()),
    fieldId: int.parse(json["field_id"].toString()),
    teamId: int.parse(json["team_id"].toString()),
    userId: int.parse(json["user_id"].toString()),
    opponentTeamId: int.parse(json["opponent_team_id"].toString()),
    opponentUserId: int.parse(json["opponent_user_id"].toString()),
    bookingDate: DateTime.parse(json["booking_date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    hourlyFee: double.parse(json["hourly_fee"].toString()),
    bookingDuration: int.parse(json["booking_duration"].toString()),
    grandTotal: double.parse(json["grand_total"].toString()),
    dueTotal: double.parse(json["due_total"].toString()),
    splitAmount: double.parse(json["split_amount"].toString()),
    opponentSplitAmount: double.parse(json["opponent_split_amount"].toString()),
    vendorTotal: double.parse(json["vendor_total"].toString()),
    adminCommission: double.parse(json["admin_commission"].toString()),
    status: json["status"],
    isChallenge: int.parse(json["is_challenge"].toString()),
    offlineId: int.parse(json["offline_id"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"]!=null ? DateTime.parse(json["deleted_at"]):null,
    fieldName: json["field_name"],
    address: json["address"],
    lat: double.parse(json["lat"].toString()),
    lng: double.parse(json["lng"].toString()),
    hourlyRate: double.parse(json["hourly_rate"].toString()),
    fieldImage: json["field_image"],
    statusMessage: json["status_message"],
    user: json["user"] != null ? Opponent.fromJson(json['user']):null,
    opponent: json["opponent"] != null ? Opponent.fromJson(json['opponent']):null,
    offlineBooking: json["offline_booking"]!=null ? OfflineBooking.fromJson(json["offline_booking"]):null,
    transaction: json["transaction"]!=null ? Transaction.fromJson(json["transaction"]):null,
    earningSummary: List<EarningSummary>.from(json["earning_summary"].map((x) => EarningSummary.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "booking_id": bookingId,
    "vendor_id": vendorId,
    "field_id": fieldId,
    "team_id": teamId,
    "user_id": userId,
    "opponent_team_id": opponentTeamId,
    "opponent_user_id": opponentUserId,
    "booking_date": "${bookingDate.year.toString().padLeft(4, '0')}-${bookingDate.month.toString().padLeft(2, '0')}-${bookingDate.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "hourly_fee": hourlyFee,
    "booking_duration": bookingDuration,
    "grand_total": grandTotal,
    "due_total": dueTotal,
    "split_amount": splitAmount,
    "opponent_split_amount": opponentSplitAmount,
    "vendor_total": vendorTotal,
    "admin_commission": adminCommission,
    "status": status,
    "is_challenge": isChallenge,
    "offline_id": offlineId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "field_name": fieldName,
    "address": address,
    "lat": lat,
    "lng": lng,
    "hourly_rate": hourlyRate,
    "field_image": fieldImage,
    "status_message": statusMessage,
    "user": user,
    "opponent": opponent,
    "offline_booking": offlineBooking.toJson(),
    "transaction": transaction.toJson(),
    "earning_summary": List<dynamic>.from(earningSummary.map((x) => x.toJson())),
  };
}

class EarningSummary {
  int id;
  String type;
  int typeId;
  String title;
  double amount;
  String sumType;
  int onlyVendor;
  DateTime createdAt;
  DateTime updatedAt;

  EarningSummary({
    required this.id,
    required this.type,
    required this.typeId,
    required this.title,
    required this.amount,
    required this.sumType,
    required this.onlyVendor,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EarningSummary.fromJson(Map<String, dynamic> json) => EarningSummary(
    id: int.parse(json["id"].toString()),
    type: json["type"],
    typeId: int.parse(json["type_id"].toString()),
    title: json["title"],
    amount: double.parse(json["amount"].toString()),
    sumType: json["sum_type"],
    onlyVendor: int.parse(json["only_vendor"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "type_id": typeId,
    "title": title,
    "amount": amount,
    "sum_type": sumType,
    "only_vendor": onlyVendor,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class OfflineBooking {
  int id;
  String customerName;
  String teamName;
  String mobileNumber;
  DateTime createdAt;
  DateTime updatedAt;

  OfflineBooking({
    required this.id,
    required this.customerName,
    required this.teamName,
    required this.mobileNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OfflineBooking.fromJson(Map<String, dynamic> json) => OfflineBooking(
    id: json["id"],
    customerName: json["customer_name"],
    teamName: json["team_name"],
    mobileNumber: json["mobile_number"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "customer_name": customerName,
    "team_name": teamName,
    "mobile_number": mobileNumber,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class Transaction {
  String txnId;
  String type;
  String txnMode;
  double amount;
  int id;
  String status;

  Transaction({
    required this.txnId,
    required this.type,
    required this.txnMode,
    required this.amount,
    required this.id,
    required this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    txnId: json["txn_id"],
    type: json["type"],
    txnMode: json["txn_mode"],
    amount: double.parse(json["amount"].toString()),
    id: int.parse(json["id"].toString()),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "txn_id": txnId,
    "type": type,
    "txn_mode": txnMode,
    "amount": amount,
    "id": id,
    "status": status,
  };
}

class Opponent {
  String name;
  String mobile;
  String profile;
  String teamName;
  String teamCity;

  Opponent({
    required this.name,
    required this.mobile,
    required this.profile,
    required this.teamName,
    required this.teamCity,
  });

  factory Opponent.fromJson(Map<String, dynamic> json) => Opponent(
    name: json["name"],
    mobile: json["mobile"],
    profile: json["profile"],
    teamName: json["team_name"],
    teamCity: json["team_city"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "mobile": mobile,
    "profile": profile,
    "team_name": teamName,
    "team_city": teamCity,
  };
}

