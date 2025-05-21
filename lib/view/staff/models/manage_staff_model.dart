
class ManageStaffModel{
  int? id;
  int? vendor_id;
  String? name;
  String? mobile;
  int? role_id;
  int? is_active;
  List<int>? fields;
  List<int>? events;

  ManageStaffModel(
      {this.id,
        this.vendor_id,
        this.name="",
        this.mobile="",
        this.role_id,
        this.is_active,
        this.fields,
        this.events
      });

  factory ManageStaffModel.fromJson(Map<String, dynamic> parsedJson){
    return ManageStaffModel(
      id: int.parse((parsedJson['id']??"0").toString()),
      vendor_id: int.parse((parsedJson['vendor_id']??"0").toString()),
      name: parsedJson['name']??"",
      mobile: parsedJson['mobile']??"",
      role_id: int.parse((parsedJson['role_id']??"0").toString()),
      is_active: int.parse((parsedJson['is_active']??"0").toString()),
      fields: ((parsedJson['fields']??[]) as List<dynamic>?)
          ?.map((e) => int.parse(e.toString()))
          .toList() ?? [],
      events: ((parsedJson['events']??[]) as List<dynamic>?)
          ?.map((e) => int.parse(e.toString()))
          .toList() ?? [],
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'id':id,
        'vendor_id':vendor_id,
        'name':name,
        'mobile':mobile,
        'role_id':role_id,
        'is_active':is_active,
        'fields':fields,
        'events':events,
      };

}
