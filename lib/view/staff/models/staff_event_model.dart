
class StaffEventModel{
  int? id;
  int? vendor_id;
  String? event_title;
  String? start_date;
  String? start_time;
  String? end_date;
  String? end_time;
  String? field_name;
  bool? is_selected;

  StaffEventModel(
      {this.id,
        this.vendor_id,
        this.event_title="",
        this.start_date="",
        this.start_time="",
        this.end_date="",
        this.end_time="",
        this.field_name="",
        this.is_selected});

  factory StaffEventModel.fromJson(Map<String, dynamic> parsedJson){
    return StaffEventModel(
      id: int.parse((parsedJson['id']??"0").toString()),
      vendor_id: int.parse((parsedJson['vendor_id']??"0").toString()),
      event_title: parsedJson['event_title']??"",
      start_date: parsedJson['start_date']??"",
      start_time: parsedJson['start_time']??"",
      end_date: parsedJson['end_date']??"",
      end_time: parsedJson['end_time']??"",
      field_name: parsedJson['field_name']??"",
      is_selected: bool.parse((parsedJson['is_selected']??"false").toString()),
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'id':id,
        'vendor_id':vendor_id,
        'event_title':event_title,
        'start_date':start_date,
        'start_time':start_time,
        'end_date':end_date,
        'end_time':end_time,
        'field_name':field_name,
        'is_selected':is_selected,
      };

}
