
class StaffFieldModel{
  int? id;
  int? vendor_id;
  String? field_name;
  String? address;
  int? is_active;
  bool? is_selected;

  StaffFieldModel(
      {this.id,
        this.vendor_id,
        this.field_name="",
        this.address="",
        this.is_selected,
        this.is_active});

  factory StaffFieldModel.fromJson(Map<String, dynamic> parsedJson){
    return StaffFieldModel(
      id: int.parse((parsedJson['id']??"0").toString()),
      vendor_id: int.parse((parsedJson['vendor_id']??"0").toString()),
      field_name: parsedJson['field_name']??"",
      address: parsedJson['address']??"",
      is_active: int.parse((parsedJson['is_active']??"0").toString()),
      is_selected: bool.parse((parsedJson['is_selected']??"false").toString()),
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'id':id,
        'vendor_id':vendor_id,
        'field_name':field_name,
        'address':address,
        'is_active':is_active,
        'is_selected':is_selected,
      };

}
