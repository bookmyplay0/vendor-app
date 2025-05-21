


import 'dart:convert';

class NotificationModel{
  int id;
  int user_id;
  String title;
  String description;
  String user_type;
  String notification_type;
  int type_id;
  String? message;
  int is_read;
  String? created_at;
  String? updated_at;


  NotificationModel(
      {required this.id,
      required this.user_id,
      required this.title,
      required this.description,
      required this.user_type,
      required this.notification_type,
      required this.type_id,
      this.message,
      required this.is_read,
      this.created_at,
      this.updated_at});

  factory NotificationModel.fromJson(Map<String, dynamic> parsedJson){
    return NotificationModel(
        id: int.parse((parsedJson['id']??"0").toString()),
        user_id: int.parse((parsedJson['user_id']??"0").toString()),
        title: parsedJson['title']??"",
        description: parsedJson['description']??"",
        user_type: parsedJson['user_type']??"",
        notification_type: parsedJson['notification_type']??"",
        type_id: int.parse((parsedJson['type_id']??"-1").toString()),
        message: parsedJson['message']??"",
        is_read: int.parse((parsedJson['is_read']??"0").toString()),
        created_at: parsedJson['created_at']??"",
      updated_at: parsedJson['updated_at']??""
    );
  }


  Map<String, dynamic> toJson() =>
      {
        'is':id.toString(),
        'user_id':user_id.toString(),
        'title':title,
        'description':description,
        'user_type':user_type,
        'notification_type':notification_type,
        'type_id':type_id.toString(),
        'message':message,
        'is_read':is_read.toString(),
        'created_at':created_at,
        'updated_at':updated_at
      };

}