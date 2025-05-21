
class StaffModel{
  int? id;
  int? vendor_id;
  String? name;
  String? mobile;
  String? profile;
  int? is_active;
  int? role_id;
  String? role;
  String? created_at;
  String? updated_at;


  StaffModel(
      {this.id,
        this.vendor_id,
        this.name="",
        this.mobile="",
        this.profile="",
        this.is_active,
        this.role_id,
        this.role="",
        this.created_at="",
        this.updated_at=""});

  factory StaffModel.fromJson(Map<String, dynamic> parsedJson){
    return StaffModel(
        id: int.parse((parsedJson['id']??"0").toString()),
        vendor_id: int.parse((parsedJson['vendor_id']??"0").toString()),
        name: parsedJson['name']??"",
        mobile: parsedJson['mobile']??"",
        profile: parsedJson['profile']??"",
        is_active: int.parse((parsedJson['is_active']??"0").toString()),
        role_id: int.parse((parsedJson['role_id']??"0").toString()),
        role: parsedJson['role']??"",
        created_at: parsedJson['created_at']??"",
        updated_at: parsedJson['updated_at']??""
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'id':id,
        'vendor_id':vendor_id,
        'name':name,
        'mobile':mobile,
        'profile':profile,
        'is_active':is_active,
        'role_id':role_id,
        'role':role,
        'created_at':created_at,
        'updated_at':updated_at
      };

}