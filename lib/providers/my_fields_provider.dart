import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/content_upload_model.dart';
import 'package:futsal_arena_vendor/models/field_model.dart';
import 'package:futsal_arena_vendor/services/file_upload_service.dart';
import 'package:futsal_arena_vendor/services/vendor_details_services.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/field_details_page.dart';
import 'package:futsal_arena_vendor/view/main_page.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MyFieldsProvider extends ChangeNotifier {
  List<FieldData> allFields = [];
  Future<List<FieldData>> getAllFields() async {
    int? vendorId = await UserSimplePreference.getVendorId();
    VendorServices().fetchAllFields(vendorId!).then((value) {
      allFields = value;
      notifyListeners();
    });
    return allFields;
  }

  FieldData? currentField;

  Future<void> fetchCurrentField(int fieldId, BuildContext context) async {
    currentField = null;
    currentField = await VendorServices().fetchFieldData(fieldId, context);
    notifyListeners();
  }

  List<File> fileList = [];
  bool isConversionToFileLoading = false;

  Future<void> convertFromContentToFile() async {
    isConversionToFileLoading = true;
    notifyListeners();
    fileList = [];
    for (var content in currentField!.contents!) {
      final response = await http.get(Uri.parse(content.filename));
      print(content.filename);
      final docDir = await getApplicationDocumentsDirectory();
      final file =
          File(join(docDir.path, '${extractFilename(content.filename)}.jpg'));
      file.writeAsBytesSync(response.bodyBytes);
      fileList.add(file);
    }
    isConversionToFileLoading = false;
    notifyListeners();
  }

  //to clear fileList
  void clearFileList() {
    fileList.clear();
    notifyListeners();
  }

  Future<void> deleteContent(int index) async {
    await FileUploadService.deleteFileFromExistingField(
            extractFilename(currentField!.contents![index].filename),
            currentField!.fieldId)
        .then((value) {
      currentField!.contents!.removeAt(index);
      fileList.removeAt(index);
    });

    notifyListeners();
  }

  bool isUpdatingLoading = false;

  Future<void> updateField(BuildContext context) async {
    isUpdatingLoading = true;
    notifyListeners();
    int? vendorId = await UserSimplePreference.getVendorId();

    var amenities = List<int>.generate(
      currentField!.amenities!.length,
      (index) => currentField!.amenities![index].id,
    );
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'field_id': currentField!.fieldId.toString(),
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'field_name': currentField!.fieldName,
      'address': currentField!.address,
      'lat': currentField!.lat,
      'lng': currentField!.lng,
      'hourly_rate': currentField!.hourlyRate,
      'is_active': currentField!.isActive ? 1 : 0,
      'amenities': amenities,
      'contents':
          currentField!.contents!.map((content) => content.toJson()).toList(),
    };
    print("checkpoint 4");

    final response = await http.post(
        Uri.parse(
            'https://theoptimiz.com/futsalv2/public/api/update_vendor_field'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body));

    log(jsonEncode(body));
    final responseBody = jsonDecode(response.body);
    final data = body['data'];
    print(responseBody['code']);

    if (response.statusCode == 200 && responseBody['code'] == 'SC_01') {
      // Form submitted successfully
      print('Form submitted successfully');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Field updated successfully'),
          ),
        );

        Navigator.popUntil(context, (route) => route.isFirst);

        await fetchCurrentField(currentField!.fieldId, context).then((value) =>
            log('FIELD :------- ${currentField!.toJson().toString()}'));
        print("checkpoint 6");

        getAllFields();
        print("checkpoint 7");
      }
      clearFileList();

      isUpdatingLoading = false;
      notifyListeners();
    } else {
      // Form submission failed
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to update field'),
          ),
        );
        // pushScreen(context, screen: const MainPage(),withNavBar: true);
      }
      isUpdatingLoading = false;
      clearFileList();

      notifyListeners();
      print('Form submission failed: ${response.statusCode}');
    }
  }

  final imgPicker = ImagePicker();
  File? imgFile;

  bool imgUploading=false;


  void openGallery() async {
    var imgGallery = await imgPicker.pickImage(source: ImageSource.gallery);
    imgFile = File(imgGallery!.path);
    imgUploading=true;
    notifyListeners();
    await FileUploadService.uploadSingleFile(imgFile!).then((value) {
      fileList.add(imgFile!);
      currentField!.contents!.add(value);
      imgUploading=false;
      notifyListeners();
      return value;
    });
    notifyListeners();
  }

  void setIsActive(bool value) {
    currentField!.isActive = value;
    notifyListeners();
  }

  bool isChangingStatus = false;

  Future<void> setStatus(bool value, BuildContext context) async {
    isChangingStatus = true;
    notifyListeners();
    const apiUrl =
        'https://theoptimiz.com/futsalv2/public/api/change_field_status';
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'field_id': currentField!.fieldId.toString(),
      'status': value ? '1' : '0',
    };
    print(body);
    final response = await http.post(Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));
    final responseBody = jsonDecode(response.body);

    if (response.statusCode == 200) {
      if (responseBody['code'] == 'SC_01' && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Field status updated successfully'),
          ),
        );
        currentField!.isActive = value;
        isChangingStatus = false;
        notifyListeners();
      } else {
        print(responseBody['code']);
        print(responseBody['message']);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(responseBody['message']),
          ),
        );
        isChangingStatus = false;
        notifyListeners();
      }
    }
  }
}

String extractFilename(String url) {
  Uri uri = Uri.parse(url);
  return uri.pathSegments.last;
}
