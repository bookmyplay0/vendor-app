


class StaffPermission{
  String? title;
  String? alias;
  bool? has_permission;


  StaffPermission(
      {this.title="",
        this.alias="",
        this.has_permission});

  factory StaffPermission.fromJson(Map<String, dynamic> parsedJson){
    return StaffPermission(
      title: parsedJson['title']??"",
      alias: parsedJson['alias']??"",
      has_permission: bool.parse((parsedJson['has_permission']??"false").toString())
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'title':title,
        'alias':alias,
        'has_permission':has_permission
      };

}