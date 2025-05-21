


import 'package:futsal_arena_vendor/view/staff/models/staff_permission.dart';

class StaffRoleModel{
  int? id;
  String? title;
  int? is_active;
  bool? is_staff_role;
  List<StaffPermission>? permissions;


  StaffRoleModel(
      {this.id,
        this.title="",
        this.is_active,
        this.is_staff_role,
        this.permissions});

  factory StaffRoleModel.fromJson(Map<String, dynamic> parsedJson){
    return StaffRoleModel(
        id: int.parse((parsedJson['id']??"0").toString()),
        title: parsedJson['title']??"",
        is_active: int.parse((parsedJson['is_active']??"0").toString()),
        is_staff_role: bool.parse((parsedJson['is_staff_role']??"false").toString()),
        permissions: (parsedJson['permissions']??[] as List).map<StaffPermission>((item) => StaffPermission.fromJson(item)).toList(),
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'id':id,
        'title':title,
        'is_active':is_active,
        'is_staff_role':is_staff_role,
        'permissions':permissions?.map((e) => e.toJson()).toList(),
      };

}