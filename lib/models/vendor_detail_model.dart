import 'dart:convert';

VendorDetails vendorDetailsFromJson(String str) => VendorDetails.fromJson(json.decode(str));
String vendorDetailsToJson(VendorDetails data) => json.encode(data.toJson());
class VendorDetails {
  String code;
  String status;
  String message;
  Data data;

  VendorDetails({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory VendorDetails.fromJson(Map<String, dynamic> json) => VendorDetails(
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
  String name;
  String mobile;
  String otp;
  String profile;
  String? accountName;
  String? accountNumber;
  String? ifscCode;
  double walletBalance;
  int isBlocked;
  DateTime createdAt;
  DateTime updatedAt;

  Data({
    required this.id,
    required this.name,
    required this.mobile,
    required this.otp,
    required this.profile,
    this.accountName,
    this.accountNumber,
    this.ifscCode,
    required this.walletBalance,
    required this.isBlocked,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: int.parse(json["id"].toString()),
    name: json["name"],
    mobile: json["mobile"],
    otp: json["otp"],
    profile: json["profile"],
    accountName: json["account_name"]??"",
    accountNumber: json["account_number"]??"",
    ifscCode: json["ifsc_code"]??"",
    walletBalance: double.parse(json["wallet_balance"].toString()),
    isBlocked: int.parse(json["is_blocked"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "mobile": mobile,
    "otp": otp,
    "profile": profile,
    "account_name": accountName,
    "account_number": accountNumber,
    "ifsc_code": ifscCode,
    "wallet_balance": walletBalance,
    "is_blocked": isBlocked,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}


ProfileUpdate profileUpdateFromJson(String str) => ProfileUpdate.fromJson(json.decode(str));
String profileUpdateToJson(ProfileUpdate data) => json.encode(data.toJson());
class ProfileUpdate {
  String code;
  String status;
  String message;
  dynamic data;

  ProfileUpdate({
    required this.code,
    required this.status,
    required this.message,
    this.data,
  });

  factory ProfileUpdate.fromJson(Map<String, dynamic> json) => ProfileUpdate(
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

