



import 'package:futsal_arena_vendor/view/staff/models/staff_event_model.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_field.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_model.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_role.dart';

class StaffData{
  StaffModel? staff;
  List<StaffFieldModel>? fields;
  List<StaffEventModel>? events;
  List<StaffRoleModel>? roles;

  StaffData(
      {this.staff,
        this.fields=const [],
        this.events=const [],
        this.roles=const []
      });



  // Convert a JSON map to a StaffData instance
  factory StaffData.fromJson(Map<String, dynamic> json) {
    return StaffData(
      staff: json['staff'] != null
          ? StaffModel.fromJson(json['staff'] as Map<String, dynamic>)
          : null,
      fields: (json['fields']??[] as List).map<StaffFieldModel>((item) => StaffFieldModel.fromJson(item)).toList(),
      events: (json['events']??[] as List).map<StaffEventModel>((item) => StaffEventModel.fromJson(item)).toList(),
      roles: (json['roles']??[] as List).map<StaffRoleModel>((item) => StaffRoleModel.fromJson(item)).toList(),
    );
  }


  // Convert the StaffData instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'staff': staff?.toJson(),
      'fields': fields?.map((e) => e.toJson()).toList(),
      'events': events?.map((e) => e.toJson()).toList(),
      'roles': roles?.map((e) => e.toJson()).toList(),
    };
  }

}
