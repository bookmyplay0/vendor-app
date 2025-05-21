import 'dart:convert';
import 'dart:io';
import 'package:futsal_arena_vendor/models/content_upload_model.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'dart:developer';

import '../utils/shared_preferences.dart';

class FileUploadService {
  static const String apiUrl =
      '${baseUrl}upload_vendor_field_content';

  // static Future<List<ContentUploadResponse>> uploadFiles(
  //     List<File> files) async {
  //   List<ContentUploadResponse> uploadedFiles = [];

  //   for (File file in files) {
  //     try {
  //       final response = await _uploadFile(file);

  //       if (response.statusCode == 200) {
  //         Map<String, dynamic> json = jsonDecode(response.body);
  //         ContentUploadResponse uploadedFile =
  //             ContentUploadResponse.fromJson(json);
  //         uploadedFiles.add(uploadedFile);
  //       } else {
  //         print('Failed to upload file: ${response.statusCode}');
  //       }
  //     } catch (e) {
  //       print('Error occurred during file upload: $e');
  //     }
  //   }

  //   return uploadedFiles;
  // }

  static Future<http.Response> _uploadFile(File file) async {
    var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    request.fields['content_type'] = 'image';
    request.files.add(await http.MultipartFile.fromPath('image', file.path));

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    return response;
  }

  static Future<ContentUploadResponse> uploadSingleFile(File file) async {
    var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    request.fields['vendor_id'] = vendorId.toString();
    request.fields['staff_id'] = staffId.toString();
    request.fields['content_type'] = 'Image';
    request.files.add(await http.MultipartFile.fromPath('image', file.path));

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      Map<String, dynamic> responseData = jsonDecode(response.body);
      return ContentUploadResponse.fromJson(responseData['data']);
    } else {
      throw Exception('Failed to upload file');
    }
  }
  //Function to delete file through filename

  static Future<void> deleteFile(String fileName) async {
    final url = Uri.parse(
        "${baseUrl}delete_vendor_field_content");
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {'vendor_id':vendorId.toString(),'staff_id':staffId.toString(),'filename': extractFilename(fileName)};
    log(body.toString());
    final response = await http.post(url, body: body);

    if (response.statusCode == 200) {
      print('File deleted Successfully');
    } else {
      print(response.statusCode);
      throw Exception('Failed to delete file');
    }
  }

  static Future<http.Response> deleteFileFromExistingField(
      String fileName, int fieldId) async {
    final url = Uri.parse(
        "${baseUrl}delete_vendor_field_content");
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final response = await http.post(url,
        body: {'filename': fileName,'vendor_id':vendorId.toString(),'staff_id':staffId.toString(), 'field_id': fieldId.toString()});

    if (response.statusCode == 200) {
      return response;
    } else {
      print(response.statusCode);
      throw Exception('Failed to delete file');
    }
  }

  static Future<http.Response> deleteTempFiles(
      List<ContentUploadResponse> contents) async {
    final List<String> list =
        contents.map((e) => extractFilename(e.filename)).toList();
    log(list.toString());
    final body = jsonEncode({
      'temp_files': list,
    });
    log(body);
    final url = Uri.parse(
        "${baseUrl}delete_vendor_field_content");
    final response = await http.post(url,
        headers: {"Content-Type": "application/json"}, body: body);

    if (response.statusCode == 200) {
      log(response.body);
      return response;
    } else {
      print(response.statusCode);
      throw Exception('Failed to delete file');
    }
  }

  //Function to show alert dialog box whether to save or discard
}

String extractFilename(String url) {
  Uri uri = Uri.parse(url);
  return uri.pathSegments.last;
}
