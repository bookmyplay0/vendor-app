


import 'dart:convert';

class MyVendorModel{
  int? staff_id;
  int? vendor_id;
  String? name;
  String? mobile;
  int? role_id;
  String? role;
  List<String>? permissions;


  MyVendorModel(
      {this.staff_id,
        this.vendor_id,
        this.name="",
        this.mobile="",
        this.role_id,
        this.role="",
        this.permissions=const []});

  factory MyVendorModel.fromJson(Map<String, dynamic> parsedJson){
    return MyVendorModel(
      staff_id: int.parse((parsedJson['staff_id']??"0").toString()),
      vendor_id: int.parse((parsedJson['vendor_id']??"0").toString()),
      name: parsedJson['name']??"",
      mobile: parsedJson['mobile']??"",
      role_id: int.parse((parsedJson['role_id']??"0").toString()),
      role: parsedJson['role']??"",
      permissions: (parsedJson['permissions']??[] as List).map<String>((item) => item.toString()).toList()
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'staff_id':staff_id,
        'vendor_id':vendor_id,
        'name':name,
        'mobile':mobile,
        'role_id':role_id,
        'role':role,
        'permissions':permissions?.map((e) => e.toString()).toList()
      };

}