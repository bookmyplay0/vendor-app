import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/content_upload_model.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';

class FieldModel {
  final String fieldName;
  final String imageUrl;
  final String area;
  final double pricePerHour;

  FieldModel({
    required this.fieldName,
    required this.imageUrl,
    required this.area,
    required this.pricePerHour,
  });
}

class FieldData {
  int vendorId;
  int fieldId;
  String fieldName;
  String address;
  double lat;
  double lng;
  double hourlyRate;
  bool isActive;
  List<Amenities>? amenities;
  List<ContentUploadResponse>? contents;
  List<UpcomingBooking>? upcomingBookings;
  OngoingBooking? ongoingBooking;
  String? fieldOwner;
  String? fieldLink;
  String? fieldImage;

  FieldData({
    required this.vendorId,
    required this.fieldId,
    required this.fieldName,
    required this.address,
    required this.lat,
    required this.lng,
    required this.hourlyRate,
    required this.isActive,
    this.amenities,
    this.contents,
    this.upcomingBookings,
    this.ongoingBooking,
    this.fieldOwner,
    this.fieldLink,
    this.fieldImage
  });

  Map<String, dynamic> toJson() {
    return {
      'vendor_id': vendorId.toString(),
      'id': fieldId.toString(),
      'field_name': fieldName,
      'address': address,
      'lat': lat,
      'lng': lng,
      'hourly_rate': hourlyRate,
      'is_active': isActive ? 1 : 0,
      'amenities': amenities?.map((e) => e.toJson()).toList(),
      'contents': contents?.map((e) => e.toJson()).toList(),
      'upcoming_bookings': upcomingBookings?.map((e) => e.toJson()).toList(),
      'ongoing_booking': ongoingBooking?.toJson(),
      'field_owner':fieldOwner??"",
      'field_link':fieldLink??"",
      'field_image':fieldImage??""
    };
  }

  factory FieldData.fromJson(Map<String, dynamic> responseData) {
    return FieldData(
      vendorId: int.parse(responseData['vendor_id'].toString()),
      fieldId: int.parse(responseData['id'].toString()),
      fieldName: responseData['field_name'],
      address: responseData['address'],
      lat: double.parse(responseData['lat'].toString()),
      lng: double.parse(responseData['lng'].toString()),
      hourlyRate: double.parse(responseData['hourly_rate'].toString()),
      isActive: responseData['is_active'].toString() == "1" ? true : false,
      amenities: responseData['amenities'] == null
          ? []
          : (responseData['amenities'] as List<dynamic>)
              .map((amenity) => Amenities.fromJson(amenity))
              .toList(),
      contents: responseData['contents'] == null
          ? []
          : (responseData['contents'] as List<dynamic>)
              .map((content) => ContentUploadResponse.fromJson(content))
              .toList(),
      upcomingBookings: responseData['upcoming_bookings'] == null
          ? []
          : (responseData['upcoming_bookings'] as List<dynamic>)
              .map((booking) => UpcomingBooking.fromJson(booking))
              .toList(),
      ongoingBooking: responseData['ongoing_booking'] == null
          ? null
          : OngoingBooking.fromJson(responseData['ongoing_booking']),
      fieldOwner: responseData['field_owner']??"",
      fieldLink: responseData['field_link']??"",
      fieldImage: responseData['field_image']??""
    );
  }
}

class UpcomingBooking {
  int id;
  String? name;
  String? userProfile;
  String? teamName;
  int userId;
  int teamId;
  DateTime bookingDate;
  DateTime startTime;
  DateTime endTime;

  UpcomingBooking({
    required this.id,
    required this.name,
    required this.userProfile,
    required this.teamName,
    required this.userId,
    required this.teamId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
  });

  factory UpcomingBooking.fromJson(Map<String, dynamic> json) {
    final bookingDate = DateTime.parse(json['booking_date']);
    final startTime = convertTimeToDateTime(bookingDate, json['start_time']);
    final endTime = convertTimeToDateTime(bookingDate, json['end_time']);
    return UpcomingBooking(
      id: int.parse(json['id'].toString()),
      name: json['name'] ?? "",
      userProfile: json['user_profile'] ?? "",
      teamName: json['team_name'] ?? "",
      userId: int.parse(json['user_id'].toString()),
      teamId: int.parse(json['team_id'].toString()),
      bookingDate: bookingDate,
      startTime: startTime,
      endTime: endTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'user_profile': userProfile,
      'team_name': teamName,
      'user_id': userId,
      'team_id': teamId,
      'booking_date': bookingDate,
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}

//Model for amenities
class Amenities {
  final int id;
  final String name;
  final Icon? icon;

  Amenities({
    required this.id,
    required this.name,
    required this.icon,
  });
  factory Amenities.fromJson(Map<dynamic, dynamic> json) {
    int id = json['id'] == null ? -1 : int.parse(json['id'].toString());
    return Amenities(
      id: id,
      name: json['title'] ?? '',
      icon: id == -1
          ? null
          : id == 1
              ? const Icon(
                  Icons.local_drink_outlined,
                  color: secondaryGrey,
                )
              : id == 2
                  ? const Icon(
                      Icons.bathroom,
                      color: secondaryGrey,
                    )
                  : id == 3
                      ? const Icon(
                          Icons.local_parking,
                          color: secondaryGrey,
                        )
                      : id == 4
                          ? const Icon(
                              Icons.sports_soccer,
                              color: secondaryGrey,
                            )
                          : id == 5
                              ? const Icon(
                                  Icons.chair,
                                  color: secondaryGrey,
                                )
                              : const Icon(
                                  Icons.wifi,
                                  color: secondaryGrey,
                                ),
    );
  }

  //toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

//"ongoing_booking":{"id":4,"name":null,"team_name":null,"user_id":-1,"team_id":-1,"booking_date":"2023-07-14","start_time":"08:00:00","end_time":"21:00:00"}
//Make a model for the above response
class OngoingBooking {
  final int id;
  final String? name;
  final String? teamName;
  final int userId;
  final int teamId;
  final DateTime bookingDate;
  final DateTime startTime;
  final DateTime endTime;

  OngoingBooking({
    required this.id,
    required this.name,
    required this.teamName,
    required this.userId,
    required this.teamId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
  });

  factory OngoingBooking.fromJson(Map<String, dynamic> json) {
    final bookingDate = DateTime.parse(json['booking_date']);
    final startTime = convertTimeToDateTime(bookingDate, json['start_time']);
    final endTime = convertTimeToDateTime(bookingDate, json['end_time']);
    return OngoingBooking(
      id: int.parse(json['id'].toString()),
      name: json['name'] ?? "",
      teamName: json['team_name'] ?? "",
      userId: int.parse(json['user_id'].toString()),
      teamId: int.parse(json['team_id'].toString()),
      bookingDate: bookingDate,
      startTime: startTime,
      endTime: endTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'team_name': teamName,
      'user_id': userId,
      'team_id': teamId,
      'booking_date': bookingDate,
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}

DateTime convertTimeToDateTime(DateTime date, String time) {
  String dateString =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $time';
  return DateTime.parse(dateString);
}
