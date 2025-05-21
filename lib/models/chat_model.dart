import 'dart:convert';

enum ChatMessageType { text, image }

class ChatMessage {
  final String text;
  final ChatMessageType messageType;
  final bool isTicket;
  bool? isSender;

  ChatMessage({
    this.text = '',
    required this.messageType,
    this.isSender,
    this.isTicket = false,
  });
}

//GET MESSAGE MODEL
GetMessageModel getMessageModelFromJson(String str) => GetMessageModel.fromJson(json.decode(str));
String getMessageModelToJson(GetMessageModel data) => json.encode(data.toJson());
class GetMessageModel {
  String code;
  String status;
  String message;
  List<Datum> data;

  GetMessageModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetMessageModel.fromJson(Map<String, dynamic> json) => GetMessageModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  int chatId;
  int senderId;
  String message;
  DateTime createdAt;
  DateTime updatedAt;

  Datum({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.message,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: int.parse(json["id"].toString()),
    chatId: int.parse(json["chat_id"].toString()),
    senderId: int.parse(json["sender_id"].toString()),
    message: json["message"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "chat_id": chatId,
    "sender_id": senderId,
    "message": message,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

//SEND MESSAGE MODEL
SendMessageModel sendMessageModelFromJson(String str) => SendMessageModel.fromJson(json.decode(str));
String sendMessageModelToJson(SendMessageModel data) => json.encode(data.toJson());
class SendMessageModel {
  String code;
  String status;
  String message;
  dynamic data;

  SendMessageModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory SendMessageModel.fromJson(Map<String, dynamic> json) => SendMessageModel(
    code: json["code"],
    status: json["status"],
    message: json["message"],
    data: json["data"]!= null ?  Datum.fromJson(json["data"]):null,
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  int chatId;
  int senderId;
  String message;
  DateTime updatedAt;
  DateTime createdAt;
  int id;

  Data({
    required this.chatId,
    required this.senderId,
    required this.message,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    chatId: int.parse(json["chat_id"].toString()),
    senderId: int.parse(json["sender_id"].toString()),
    message: json["message"],
    updatedAt: DateTime.parse(json["updated_at"]),
    createdAt: DateTime.parse(json["created_at"]),
    id: int.parse(json["id"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "chat_id": chatId,
    "sender_id": senderId,
    "message": message,
    "updated_at": updatedAt.toIso8601String(),
    "created_at": createdAt.toIso8601String(),
    "id": id,
  };
}

