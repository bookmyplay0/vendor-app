import 'dart:convert';

UserListModel userListModelFromJson(String str) => UserListModel.fromJson(json.decode(str));
String userListModelToJson(UserListModel data) => json.encode(data.toJson());
class UserListModel {
  String code;
  String status;
  String message;
  List<UserData> data;

  UserListModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory UserListModel.fromJson(Map<String, dynamic> json) => UserListModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: List<UserData>.from(json["data"].map((x) => UserData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class UserData {
  int id;
  int vendorId;
  String name;
  String mobile;
  String? otp;
  String profile;
  int isActive;
  int roleId;
  DateTime createdAt;
  DateTime updatedAt;
  String title;

  UserData({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.mobile,
    this.otp,
    required this.profile,
    required this.isActive,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    name: json["name"],
    mobile: json["mobile"],
    otp: json["otp"].toString(),
    profile: json["profile"],
    isActive: int.parse(json["is_active"].toString()),
    roleId: int.parse(json["role_id"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "name": name,
    "mobile": mobile,
    "otp": otp,
    "profile": profile,
    "is_active": isActive,
    "role_id": roleId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "title": title,
  };
}



//VENDOR USER DETAILS MODEL
VendorUserDetailsModel vendorUserDetailsModelFromJson(String str) => VendorUserDetailsModel.fromJson(json.decode(str));

String vendorUserDetailsModelToJson(VendorUserDetailsModel data) => json.encode(data.toJson());

class VendorUserDetailsModel {
  String code;
  String status;
  String message;
  Data data;

  VendorUserDetailsModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory VendorUserDetailsModel.fromJson(Map<String, dynamic> json) => VendorUserDetailsModel(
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
  Staff staff;
  List<Field> fields;
  List<Role> roles;

  Data({
    required this.staff,
    required this.fields,
    required this.roles,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    staff: Staff.fromJson(json["staff"]),
    fields: List<Field>.from(json["fields"].map((x) => Field.fromJson(x))),
    roles: List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "staff": staff.toJson(),
    "fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
  };
}

class Field {
  int id;
  int vendorId;
  String fieldName;
  String address;
  int isActive;
  bool isSelected;

  Field({
    required this.id,
    required this.vendorId,
    required this.fieldName,
    required this.address,
    required this.isActive,
    required this.isSelected,
  });

  factory Field.fromJson(Map<String, dynamic> json) => Field(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    fieldName: json["field_name"],
    address: json["address"],
    isActive: int.parse(json["is_active"].toString()),
    isSelected: bool.parse(json["is_selected"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "field_name": fieldName,
    "address": address,
    "is_active": isActive,
    "is_selected": isSelected,
  };
}

class Role {
  int id;
  int vendorId;
  String title;
  int isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String rolePermissions;
  bool isStaffRole;

  Role({
    required this.id,
    required this.vendorId,
    required this.title,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
    required this.rolePermissions,
    required this.isStaffRole,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    title: json["title"],
    isActive: int.parse(json["is_active"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    rolePermissions: json["role_permissions"],
    isStaffRole: bool.parse(json["is_staff_role"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "title": title,
    "is_active": isActive,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "role_permissions": rolePermissions,
    "is_staff_role": isStaffRole,
  };
}

class Staff {
  int id;
  int vendorId;
  String name;
  String mobile;
  String? otp;
  String profile;
  int isActive;
  int roleId;
  DateTime createdAt;
  DateTime updatedAt;

  Staff({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.mobile,
    this.otp,
    required this.profile,
    required this.isActive,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Staff.fromJson(Map<String, dynamic> json) => Staff(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    name: json["name"],
    mobile: json["mobile"],
    otp: json["otp"]??"",
    profile: json["profile"],
    isActive: int.parse(json["is_active"].toString()),
    roleId: int.parse(json["role_id"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "name": name,
    "mobile": mobile,
    "otp": otp,
    "profile": profile,
    "is_active": isActive,
    "role_id": roleId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}



//USER UPDATE MODEL
UserUpdateModel userUpdateModelFromJson(String str) => UserUpdateModel.fromJson(json.decode(str));
String userUpdateModelToJson(UserUpdateModel data) => json.encode(data.toJson());
class UserUpdateModel {
  String code;
  String status;
  String message;
  dynamic data;

  UserUpdateModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory UserUpdateModel.fromJson(Map<String, dynamic> json) => UserUpdateModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json['data'] != null ? UpdateData.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class UpdateData {
  int id;
  int vendorId;
  String name;
  String mobile;
  String? otp;
  String profile;
  int isActive;
  int roleId;
  DateTime createdAt;
  DateTime updatedAt;

  UpdateData({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.mobile,
    this.otp,
    required this.profile,
    required this.isActive,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UpdateData.fromJson(Map<String, dynamic> json) => UpdateData(
    id: int.parse(json["id"].toString()),
    vendorId: int.parse(json["vendor_id"].toString()),
    name: json["name"],
    mobile: json["mobile"],
    otp: json["otp"]??"",
    profile: json["profile"],
    isActive: int.parse(json["is_active"].toString()),
    roleId: int.parse(json["role_id"].toString()),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "vendor_id": vendorId,
    "name": name,
    "mobile": mobile,
    "otp": otp,
    "profile": profile,
    "is_active": isActive,
    "role_id": roleId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

//DELETE A USER
UserDeleteModel userDeleteModelFromJson(String str) => UserDeleteModel.fromJson(json.decode(str));
String userDeleteModelToJson(UserDeleteModel data) => json.encode(data.toJson());
class UserDeleteModel {
  String code;
  String status;
  String message;
  dynamic data;

  UserDeleteModel({
    required this.code,
    required this.status,
    required this.message,
    this.data,
  });

  factory UserDeleteModel.fromJson(Map<String, dynamic> json) => UserDeleteModel(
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

//USER ADD MODEL
UserAddModel userAddModelFromJson(String str) => UserAddModel.fromJson(json.decode(str));
String userAddModelToJson(UserAddModel data) => json.encode(data.toJson());
class UserAddModel {
  String code;
  String status;
  String message;
  dynamic data;

  UserAddModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory UserAddModel.fromJson(Map<String, dynamic> json) => UserAddModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json['data'] != null ? AddData.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class AddData {
  int vendorId;
  String name;
  String mobile;
  String profile;
  int isActive;
  int roleId;

  AddData({
    required this.vendorId,
    required this.name,
    required this.mobile,
    required this.profile,
    required this.isActive,
    required this.roleId,
  });

  factory AddData.fromJson(Map<String, dynamic> json) => AddData(
    vendorId: int.parse(json["vendor_id"].toString()),
    name: json["name"],
    mobile: json["mobile"],
    profile: json["profile"],
    isActive: int.parse(json["is_active"].toString()),
    roleId: int.parse(json["role_id"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "vendor_id": vendorId,
    "name": name,
    "mobile": mobile,
    "profile": profile,
    "is_active": isActive,
    "role_id": roleId,
  };
}


//GET DETAILS FOR ADD USER
AddDetailsModel addDetailsModelFromJson(String str) => AddDetailsModel.fromJson(json.decode(str));
String addDetailsModelToJson(AddDetailsModel data) => json.encode(data.toJson());
class AddDetailsModel {
  String code;
  String status;
  String message;
  DataAdd data;

  AddDetailsModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddDetailsModel.fromJson(Map<String, dynamic> json) => AddDetailsModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: DataAdd.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class DataAdd {
  dynamic staff;
  List<Field> fields;
  List<Role> roles;

  DataAdd({
    this.staff,
    required this.fields,
    required this.roles,
  });

  factory DataAdd.fromJson(Map<String, dynamic> json) => DataAdd(
    staff: json["staff"],
    fields: List<Field>.from(json["fields"].map((x) => Field.fromJson(x))),
    roles: List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "staff": staff,
    "fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
  };
}
//
// class Field {
//   int id;
//   String vendorId;
//   String fieldName;
//   String address;
//   String isActive;
//   bool isSelected;
//
//   Field({
//     required this.id,
//     required this.vendorId,
//     required this.fieldName,
//     required this.address,
//     required this.isActive,
//     required this.isSelected,
//   });
//
//   factory Field.fromJson(Map<String, dynamic> json) => Field(
//     id: json["id"],
//     vendorId: json["vendor_id"],
//     fieldName: json["field_name"],
//     address: json["address"],
//     isActive: json["is_active"],
//     isSelected: json["is_selected"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "vendor_id": vendorId,
//     "field_name": fieldName,
//     "address": address,
//     "is_active": isActive,
//     "is_selected": isSelected,
//   };
// }
//
// class Role {
//   int id;
//   String vendorId;
//   String title;
//   String isActive;
//   DateTime createdAt;
//   DateTime updatedAt;
//   String rolePermissions;
//   bool isStaffRole;
//
//   Role({
//     required this.id,
//     required this.vendorId,
//     required this.title,
//     required this.isActive,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.rolePermissions,
//     required this.isStaffRole,
//   });
//
//   factory Role.fromJson(Map<String, dynamic> json) => Role(
//     id: json["id"],
//     vendorId: json["vendor_id"],
//     title: json["title"],
//     isActive: json["is_active"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//     rolePermissions: json["role_permissions"],
//     isStaffRole: json["is_staff_role"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "vendor_id": vendorId,
//     "title": title,
//     "is_active": isActive,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//     "role_permissions": rolePermissions,
//     "is_staff_role": isStaffRole,
//   };
// }
