import 'package:flutter/material.dart';

import 'field_model.dart';

class EventTempModel {
  final String eventName;
  final FieldModel field;
  final DateTime startDateTime;
  final String imageUrl;

  EventTempModel(
      {required this.eventName,
      required this.field,
      required this.startDateTime,
      required this.imageUrl});
}

class EventModel {
  int id;
  String eventTitle;
  int fieldId;
  String mobile;
  DateTime startData;
  TimeOfDay startTime;
  DateTime endDate;
  TimeOfDay endTime;
  String description;
  int maxParticipation;
  double eventFee;
  DateTime? deadline;
  String imageUrl;
  bool isActive;
  int total_participants;
  double total_collection;
  int min_points;

  //Constructor
  EventModel(
      {required this.id,
      required this.fieldId,
      required this.eventTitle,
      required this.mobile,
      required this.startData,
      required this.startTime,
      required this.endDate,
      required this.endTime,
      required this.description,
      required this.maxParticipation,
      required this.eventFee,
      required this.deadline,
      required this.imageUrl,
      required this.isActive,
      required this.total_participants,
      required this.total_collection,
      required this.min_points});
  //ToJson

  Map<String, dynamic> toJson() => {
        'id': id,
        'field_id': fieldId,
        'event_title': eventTitle,
        'mobile': mobile,
        'start_date': startData,
        'start_time': startTime,
        'end_date': endDate,
        'end_time': endTime,
        'description': description,
        'max_participation': maxParticipation,
        'event_fee': eventFee,
        'event_deadline': deadline,
        'image': imageUrl,
        'is_active': isActive,
        'total_participants': total_participants,
        'total_collection': total_collection,
        'min_points': min_points
      };

  //FromJson
  factory EventModel.fromJson(Map<String, dynamic> json) {
    // Parse start time
    String startTimeStr = json['start_time'];
    List<String> startTimeParts = startTimeStr.split(':');
    TimeOfDay startTime = TimeOfDay(
      hour: int.parse(startTimeParts[0]),
      minute: int.parse(startTimeParts[1]),
    );

    // Parse end time
    String endTimeStr = json['end_time'];
    List<String> endTimeParts = endTimeStr.split(':');
    TimeOfDay endTime = TimeOfDay(
      hour: int.parse(endTimeParts[0]),
      minute: int.parse(endTimeParts[1]),
    );
    return EventModel(
      id: int.parse(json['id'].toString()),
      fieldId: int.parse(json['field_id'].toString()),
      eventTitle: json['event_title'],
      mobile: json['mobile'],
      startData: DateTime.parse(json['start_date'].toString()),
      startTime: startTime,
      endDate: DateTime.parse(json['end_date'].toString()),
      endTime: endTime,
      description: json['description'],
      maxParticipation: int.parse(json['max_participation'].toString()),
      eventFee: double.parse(json['event_fee'].toString()),
      deadline: DateTime.parse(json['event_deadline'].toString()),
      imageUrl: json['image'],
      isActive: json['is_active'].toString() == '1',
      total_participants:
          int.parse((json['total_participants'] ?? '0').toString()),
      total_collection:
          double.parse((json['total_collection'] ?? "0").toString()),
      min_points: int.parse((json['min_points'] ?? "0").toString()),
    );
  }
}

class EventFieldData {
  final int id;
  final String name;
  final String address;
  final double hourlyRate;

  EventFieldData({
    required this.id,
    required this.name,
    required this.address,
    required this.hourlyRate,
  });

  factory EventFieldData.fromJson(Map<String, dynamic> json) => EventFieldData(
        id: json['id'],
        name: json['field_name'],
        address: json['address'],
        hourlyRate: double.tryParse(json['hourly_rate'].toString()) ?? 0.0,
      );
}

class EventParticipantModel {
  final int id;
  final int eventId;
  final String bookingId;
  final int userId;
  final int teamId;
  final String status;
  final String? teamName;
  final String? teamCity;
  final String? teamProfile;
  final int points;
  final int memberCount;
  final int ownerId;
  final String? ownerName;
  final String? ownerMobile;

  EventParticipantModel(
      {required this.id,
      required this.eventId,
      required this.bookingId,
      required this.userId,
      required this.teamId,
      required this.status,
      required this.teamName,
      required this.teamCity,
      required this.teamProfile,
      required this.points,
      required this.memberCount,
      required this.ownerId,
      this.ownerName,
      this.ownerMobile});

  factory EventParticipantModel.fromJson(Map<String, dynamic> json) {
    return EventParticipantModel(
        id: int.parse(json['id'].toString()),
        eventId: int.parse(json['event_id'].toString()),
        bookingId: json['booking_id'].toString(),
        userId: int.parse(json['user_id'].toString()),
        teamId: int.parse(json['team_id'].toString()),
        status: json['status'],
        teamName: json['team_name'] ?? "",
        teamCity: json['team_city'] ?? "",
        teamProfile: json['team_profile'] ?? "",
        points: int.parse(json['points'].toString()),
        memberCount: int.parse(json['member_count'].toString()),
        ownerId: int.parse(json['owner_id'].toString()),
        ownerName: json['owner_name'],
        ownerMobile: json['owner_mobile']);
  }
}
