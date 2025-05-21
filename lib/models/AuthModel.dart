import 'dart:convert';

LoginResponseModel loginResponseModelFromJson(String str) => LoginResponseModel.fromJson(json.decode(str));
class LoginResponseModel {
  String code;
  String status;
  String message;
  dynamic data;

  LoginResponseModel({
    required this.code,
    required this.status,
    required this.message,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json["data"],
  );
}


OtpResponseModel otpResponseModelFromJson(String str) => OtpResponseModel.fromJson(json.decode(str));
String otpResponseModelToJson(OtpResponseModel data) => json.encode(data.toJson());
class OtpResponseModel {
  String code;
  String status;
  String message;
  dynamic data;

  OtpResponseModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory OtpResponseModel.fromJson(Map<String, dynamic> json) => OtpResponseModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json['data'] != null ? Data.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data?.toJson(),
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
    this.accountName='',
    this.accountNumber='',
    this.ifscCode='',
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
    accountName: json["account_name"],
    accountNumber: json["account_number"],
    ifscCode: json["ifsc_code"],
    walletBalance: double.parse(json["wallet_balance"].toString()),
    isBlocked: int.parse(json["is_blocked"].toString()),
    createdAt: DateTime.parse(json["created_at"].toString()),
    updatedAt: DateTime.parse(json["updated_at"].toString()),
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




SignupModel signupModelFromJson(String str) => SignupModel.fromJson(json.decode(str));
String signupModelToJson(SignupModel data) => json.encode(data.toJson());
class SignupModel {
  String code;
  String status;
  String message;
  dynamic data;

  SignupModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json['data'] != null ? Data.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

