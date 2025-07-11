import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/content_upload_model.dart';
import '../services/file_upload_service.dart';
import 'dart:developer';

import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../view/main_page.dart';
import 'my_fields_provider.dart';
import '../view/field_details_page.dart';

class AddFieldProvider extends ChangeNotifier {
  List<File> dataList = [];
  List<int> indexLoading = [];

  String fieldName = '';
  String address = '';
  double lat = 0.0; // Dummy latitude
  double lng = 0.0; // Dummy longitude
  double hourlyRate = 0.0;
  bool isActive = false;
  List<int> amenities = [];
  List<ContentUploadResponse> content = [];

  bool imgUploading = false;

  File? imgFile;
  final imgPicker = ImagePicker();

  void addAmenity(int index) {
    if (!amenities.contains(index)) {
      amenities.add(index);
      notifyListeners();
    }
  }

  void removeAmenity(int index) {
    if (amenities.contains(index)) {
      amenities.remove(index);
      notifyListeners();
    }
  }

  Future<void> clearForm() async {
    fieldName = '';
    address = '';
    lat = 0.0;
    lng = 0.0;
    hourlyRate = 0.0;
    isActive = false;
    amenities.clear();
    if (content.isNotEmpty) {
      await FileUploadService.deleteTempFiles(content).then((value) {
        content.clear();
        dataList.clear();
      });
    } else {
      dataList.clear();
    }

    notifyListeners();
  }

  void openCamera() async {
    var imgCamera = await imgPicker.pickImage(source: ImageSource.camera);
    imgFile = File(imgCamera!.path);
    dataList.add(imgFile!);
    notifyListeners();
  }

  void openGallery() async {
    var imgGallery = await imgPicker.pickImage(source: ImageSource.gallery);
    if (imgGallery != null) {
      imgFile = File(imgGallery.path);
      dataList.add(imgFile!);
      log(imgFile!.path.toString());
      imgUploading = true;
      indexLoading.add(dataList.length - 1);
      notifyListeners();
      ContentUploadResponse response =
          await FileUploadService.uploadSingleFile(imgFile!);
      content.add(response);
      imgUploading = false;
      indexLoading.remove(dataList.length - 1);
      notifyListeners();
      notifyListeners();
    }
  }

  int _loadingIndex = -1;

  int get loadingIndex => _loadingIndex;
  bool get isAnyLoading => _loadingIndex != -1;

  void setLoadingIndex(int index) {
    _loadingIndex = index;
    notifyListeners();
  }

  Future<void> deleteData(int index) async {
    await FileUploadService.deleteFile(content[index].filename).then((value) {
      dataList.removeAt(index);
      content.removeAt(index);
      _loadingIndex = -1;
      notifyListeners();
    }).onError((error, stack) {
      _loadingIndex = -1;
      notifyListeners();
    });
  }

  Future<void> submitForm(
    BuildContext context,
  ) async {
    await ApiService.submitForm(
      fieldName,
      address,
      lat,
      lng,
      hourlyRate,
      isActive,
      amenities,
      content,
      context,
    );

    // clearForm();
  }

  Future<void> displayDialogBoxToSaveOrDiscardChanges(
      BuildContext context) async {
    // set up the buttons
    Widget cancelButton = TextButton(
      child: const Text("Ok"),
      onPressed: () async {
        await clearForm();
        if (context.mounted) {
          Navigator.pop(context);
          Navigator.pop(context);
        }
      },
    );
    Widget continueButton = TextButton(
      child: const Text("Cancel"),
      onPressed: () {
        Navigator.pop(context);
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(
        "Changes will not be saved",
        style: GoogleFonts.poppins(
            fontSize: 16, color: primaryOrange, fontWeight: FontWeight.w600),
      ),
      backgroundColor: Colors.white,
      // content: const Text("Changes will not be saved!"),
      actions: [
        cancelButton,
        continueButton,
      ],
    );

    // show the dialog
    if (content.isNotEmpty) {
      await showDialog(
        context: context,
        builder: (BuildContext context) {
          return alert;
        },
      );
    } else {
      Navigator.of(context).pop();
    }
  }
}

class ApiService {
  static const String apiUrl =
      'https://bookmyplay.in/futsalv2/public/api/add_vendor_field';

  // static Future<void> submitForm(FieldData fieldData) async {
  //   final response = await http.post(Uri.parse(apiUrl),
  //       headers: {'Content-Type': 'application/json'},
  //       body: jsonEncode(fieldData.toJson()));

  //   if (response.statusCode == 200) {
  //     // Form submitted successfully
  //     print('Form submitted successfully');
  //     log(response.body);
  //   } else {
  //     // Form submission failed
  //     print('Form submission failed: ${response.statusCode}');
  //   }
  // }
  static Future<void> submitForm(
    String fieldName,
    String address,
    double lat,
    double lng,
    double hourlyRate,
    bool isActive,
    List<int> amenities,
    List<ContentUploadResponse> contents,
    BuildContext context,
  ) async {
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId = await UserSimplePreference.getSelectedStaffId();

      final fieldData = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'field_name': fieldName,
        'address': address,
        'lat': lat,
        'lng': lng,
        'hourly_rate': hourlyRate,
        'is_active': isActive ? 1 : 0,
        'amenities': amenities,
        'contents': contents.map((content) => content.toJson()).toList(),
      };
      print('checkpoint 2');

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(fieldData),
      );
      print('checkpoint 3');

      print(jsonEncode(fieldData));
      if (response.statusCode == 200) {
        // Form submitted successfully
        print('checkpoint 4');

        if (jsonDecode(response.body)['code'] == 'SC_01') {
          print('Form submitted successfully');
          final data = jsonDecode(response.body)['data'];
          // Instead of popUntil, just push FieldDetailsPage
          if (context.mounted) {
            Provider.of<MyFieldsProvider>(context, listen: false)
                .fetchCurrentField(int.parse(data['id'].toString()), context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const FieldDetailsPage(),
              ),
            );
          }
        } else {
          print(
              'Form submission failed: ${jsonDecode(response.body)['message']}');
        }
        log(response.body);
        print('checkpoint 5');

        //  return FieldData.fromJson(jsonDecode(response.body)['data']);
      } else {
        // Form submission failed
        print('Form submission failed: ${response.statusCode}');
        print('checkpoint 1');
      }
    } catch (e) {
      print(e);
    }
  }

  //To update an existing field

  static Future<void> deleteField(String fieldId, BuildContext context) async {
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId = await UserSimplePreference.getSelectedStaffId();

      final response = await http.post(
          Uri.parse(
              'https://bookmyplay.in/futsalv2/public/api/delete_vendor_field'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'field_id': fieldId.toString(),
            'vendor_id': vendorId.toString(),
            'staff_id': staffId.toString()
          }));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        if (body['code'] == 'SC_01' && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Field deleted successfully'),
              backgroundColor: Colors.green,
            ),
          );
          pushScreen(context, screen: const MainPage(), withNavBar: true);
        }
        print('Field deleted successfully');
        log(response.body);
      } else {
        print('Field deletion failed: ${response.statusCode}');
      }
    } catch (e) {
      print(e);
    }
  }
}
