import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../models/event_model.dart';
import '../services/event_service.dart';
import '../utils/constants.dart';
import 'field_provider.dart';

class EventProvider extends ChangeNotifier {
  final imgPicker = ImagePicker();

  List<EventTempModel> events = [
    EventTempModel(
      eventName: 'Futsal Fever Cup',
      field: FieldProvider().fields[0],
      startDateTime: DateTime(2023, 6, 20, 11, 0, 0),
      imageUrl:
          'https://img.freepik.com/premium-vector/cricket-background_1302-17307.jpg?w=1060',
    ),
    EventTempModel(
        eventName: 'Futsal Legend Trophy',
        field: FieldProvider().fields[1],
        startDateTime: DateTime(2023, 6, 23, 9, 0, 0),
        imageUrl:
            'https://d1csarkz8obe9u.cloudfront.net/posterpreviews/soccer-stadium-postcard-template-design-02f5935831d40f0c71c9a4e9fd5dea55_screen.jpg?ts=1652722405'),
    EventTempModel(
        eventName: '2 vs 2 League',
        field: FieldProvider().fields[1],
        startDateTime: DateTime(2023, 6, 29, 10, 0, 0),
        imageUrl:
            'https://www.shutterstock.com/image-illustration/futsal-ball-center-futuristic-indoor-260nw-2024869613.jpg'),
  ];
  void openGallery() async {
    var imgGallery = await imgPicker.pickImage(source: ImageSource.gallery);
    imgFile = File(imgGallery!.path);
    log(imgFile!.path.toString());
    notifyListeners();
  }

  //Function to make imgFile null
  void clearImage() {
    imgFile = null;
    notifyListeners();
  }

  //Create all variables for post request
  String description = '';
  int maxParticipation = -1;
  double eventFee = -1;
  int min_points=0;
  DateTime? deadline;
  bool isActive = false;
  String mobile = '';
  String eventTitle = '';
  File? imgFile;
  DateTime? startDate;
  TimeOfDay? startTime;
  DateTime? endDate;
  TimeOfDay? endTime;

  int fieldId = -1;
  EventModel? currentEvent;
  EventFieldData? currentField;
  bool isEventLoading = false;

  //change field
  void changeField(int index) {
    currentField = fields![index];
    fieldId = fields![index].id;
    notifyListeners();
  }

  //Event service function call for creating vendor
  Future<void> createEvent(BuildContext context) async {
    if (fieldId == -1) {
      showToast('Please select a field');
      return;
    }

    if (eventTitle.isEmpty) {
      showToast('Please enter a title');
      return;
    }

    if (description.isEmpty) {
      showToast('Please enter a description');
      return;
    }

    if (mobile.isEmpty || mobile.length != 10) {
      showToast('Please enter valid mobile number');
      return;
    }

    if (startDate == null) {
      showToast('Please select a start date');
      return;
    }

    if (startTime == null) {
      showToast('Please select a start time');
      return;
    }

    if (endDate == null) {
      showToast('Please select an end date');
      return;
    }

    if (endTime == null) {
      showToast('Please select an end time');
      return;
    }

    if (deadline == null) {
      showToast('Please select a close date');
      return;
    }


    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

// Combine date and time
    DateTime startDateTime = DateTime(
      startDate!.year,
      startDate!.month,
      startDate!.day,
      startTime!.hour,
      startTime!.minute,
    );

    DateTime endDateTime = DateTime(
      endDate!.year,
      endDate!.month,
      endDate!.day,
      endTime!.hour,
      endTime!.minute,
    );

// Validate all conditions
    if (startDate!.isAtSameMomentAs(today) || startDate!.isBefore(today)) {
      showToast('Start date must be after today');
      return;
    }

    if (endDate!.isAtSameMomentAs(today) || endDate!.isBefore(today)) {
      showToast('End date must be after today');
      return;
    }

    if (deadline!.isAtSameMomentAs(today) || deadline!.isBefore(today)) {
      showToast('Deadline date must be after today');
      return;
    }

    if (!endDateTime.isAfter(startDateTime)) {
      showToast('End date/time must be after start date/time');
      return;
    }

    if (deadline!.isAfter(startDateTime)) {
      showToast('Deadline must be on or before start date/time');
      return;
    }

    if (maxParticipation == -1) {
      showToast('Please enter a maximum number of participants');
      return;
    }

    if (eventFee == -1) {
      showToast('Please enter an event fee');
      return;
    }
    
    if (imgFile == null) {
      showToast('Please select an image');
      return;
    }

    isEventLoading = true;
    notifyListeners();
    final event = await EventService.createVendorEvent(
      fieldId: fieldId,
      eventTitle: eventTitle,
      mobile: mobile,
      startDate: startDate!,
      startTime: startTime!,
      endDate: endDate!,
      endTime: endTime!,
      description: description,
      maxParticipation: maxParticipation,
      min_points: min_points,
      eventFee: eventFee,
      deadline: deadline,
      isActive: isActive,
      image: imgFile!,
      context: context,
    );
    try {
      currentEvent = event;
      await fetchEventParticipants();
      getFieldById(currentEvent!.fieldId);
    } catch (e) {}

    isEventLoading = false;
    notifyListeners();
  }

  Future<void> updateEvent(BuildContext context) async {
    isEventLoading = true;
    notifyListeners();
    await EventService.updateVendorEvents(
      id: currentEvent!.id,
      fieldId: currentEvent!.fieldId,
      eventTitle: currentEvent!.eventTitle,
      mobile: currentEvent!.mobile,
      startDate: currentEvent!.startData,
      startTime: currentEvent!.startTime,
      endDate: currentEvent!.endDate,
      endTime: currentEvent!.endTime,
      description: currentEvent!.description,
      maxParticipation: currentEvent!.maxParticipation,
      min_points: currentEvent!.min_points,
      eventFee: currentEvent!.eventFee,
      deadline: currentEvent!.deadline,
      isActive: currentEvent!.isActive,
      image: imgFile,
      context: context,
    );
    // await fetchEventDetails().then((value) {
    //   fetchEventParticipants();
    //   getFieldById(currentEvent!.fieldId);
    //   isEventLoading = false;
    //   notifyListeners();
    // });
  }

  setIsEventLoading() {
    isEventLoading = !isEventLoading;
    notifyListeners();
  }

  List<EventFieldData>? fields = [];
  Future<void> fetchAllFields() async {
    fields = await EventService.getVendorAllFields();
    if (fields!.isNotEmpty) {
      currentField = fields![0];
      fieldId = currentField!.id;
    }
    notifyListeners();
  }

  //Make a function to return an EventFieldData from fields with given id in parameter
  void getFieldById(int id) {
    currentField = fields!.firstWhere((element) => element.id == id);
  }

  //Make a function similar for event
  void getEventById(int id) {
    currentEvent = allEvents!.firstWhere((element) => element.id == id);
    getFieldById(currentEvent!.fieldId);
  }

  //Update Events
  // Future<void> updateEvent(BuildContext context) async {
  //   final event = await EventService.updateVendorEvents(
  //     fieldId: fieldId,
  //     eventTitle: eventTitle,
  //     mobile: mobile,
  //     startDate: startDate!,
  //     startTime: startTime!,
  //     endDate: endDate!,
  //     endTime: endTime!,
  //     description: description,
  //     maxParticipation: maxParticipation,
  //     eventFee: eventFee,
  //     deadline: deadline,
  //     isActive: isActive,
  //     image: imgFile!,
  //     context: context,
  //     id: currentEvent!.id,
  //   );
  //   currentEvent = event;
  //   await fetchEventParticipants();
  //   getFieldById(currentEvent!.fieldId);

  //   notifyListeners();
  // }

  //To get list of all events
  List<EventModel>? allEvents = [];
  int fromId = 0;
  Future<void> fetchAllEvents() async {
    allEvents = await EventService.getAllVendorEvents(fromId);
    notifyListeners();
  }

  //To get event details
  Future<void> fetchEventDetails() async {
    currentEvent = await EventService.getVendorEventDetails(currentEvent!.id);
    print("Current event is");
    print(currentEvent!.toJson());
    fetchEventParticipants();
    notifyListeners();
  }

  List<EventParticipantModel> participants = [];
  Future<void> fetchEventParticipants() async {
    participants = await EventService.getEventParticipants(currentEvent!.id);
    notifyListeners();
  }

  //Function to clear everything
  void clearAll() {
    description = '';
    maxParticipation = -1;
    eventFee = -1;
    deadline = null;
    isActive = false;
    mobile = '';
    imgFile = null;
    startDate = null;
    startTime = null;
    endDate = null;
    endTime = null;
    fieldId = -1;
    currentEvent = null;
    currentField = null;
    participants = [];
    clearImage();
    notifyListeners();
  }

  setCurrentEventNull() {
    currentEvent = null;
    notifyListeners();
  }

  bool isConversionToFileLoading = false;

  Future<void> convertFromContentToFile() async {
    isConversionToFileLoading = true;
    notifyListeners();
    final response = await http.get(Uri.parse(currentEvent!.imageUrl));
    print(currentEvent!.imageUrl);
    final docDir = await getApplicationDocumentsDirectory();
    imgFile = File(
        join(docDir.path, '${extractFilename(currentEvent!.imageUrl)}.jpg'));
    imgFile!.writeAsBytesSync(response.bodyBytes);
    isConversionToFileLoading = false;
    notifyListeners();
  }

  bool isCreatingEvent = false;
  setIsCreatingEvent() {
    isCreatingEvent = !isCreatingEvent;
  }
}

String extractFilename(String url) {
  Uri uri = Uri.parse(url);
  return uri.pathSegments.last;
}
