import 'dart:convert';

class QrModel{

  String futsalName;
  String futsalAddress;
  double futsalAmount;
  String userName;
  String qrUrl;

  QrModel({
    required this.futsalName,
    required this.futsalAddress,
    required this.futsalAmount,
    required this.userName,
    required this.qrUrl
  });
}


QrFieldModel qrFieldModelFromJson(String str) => QrFieldModel.fromJson(json.decode(str));
String qrFieldModelToJson(QrFieldModel data) => json.encode(data.toJson());
class QrFieldModel {
  String code;
  String status;
  String message;
  List<Datum> data;

  QrFieldModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory QrFieldModel.fromJson(Map<String, dynamic> json) => QrFieldModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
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

  Datum({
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

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "field_name": fieldName,
    "address": address,
    "lat": lat,
    "lng": lng,
    "hourly_rate": hourlyRate,
    "field_link": fieldLink,
    "field_owner": fieldOwner,
    "is_active": isActive,
    "deleted_at": deletedAt,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "image": image,
  };
}


FieldOwnerModel fieldOwnerModelFromJson(String str) => FieldOwnerModel.fromJson(json.decode(str));
String fieldOwnerModelToJson(FieldOwnerModel data) => json.encode(data.toJson());
class FieldOwnerModel {
  String code;
  String status;
  String message;
  Data data;

  FieldOwnerModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory FieldOwnerModel.fromJson(Map<String, dynamic> json) => FieldOwnerModel(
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

  Data({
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
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
    deletedAt: json["deleted_at"]!=null ? DateTime.parse(json["deleted_at"]):null,
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "field_name": fieldName,
    "address": address,
    "lat": lat,
    "lng": lng,
    "hourly_rate": hourlyRate,
    "field_link": fieldLink,
    "field_owner": fieldOwner,
    "is_active": isActive,
    "deleted_at": deletedAt,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
