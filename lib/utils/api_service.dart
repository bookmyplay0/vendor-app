

import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';
import 'package:futsal_arena_vendor/utils/result.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart';

import 'constants.dart';
import 'custom_exception.dart';

// Define a reusable HTTP client
class ApiService {
  static const String HOST = ApiClient.HOST;

  Future<Result<T, CustomException>> post<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>)
        fromJson, // Callback to parse the response data
  }) async {
    final uri = Uri.https(HOST, endpoint);
    final headers = {"Content-Type": "application/json"};

    try {
      final response = await http.post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );

      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if(json['status']=="SUCCESS"){
          return Success(fromJson(json['data']!=null && json['data'] is List ? {"data": json['data']}:json['data'] ?? {}),successCode: json['code']);
        }else{
          return Failure(CustomException(message: json['message'],code: json['code']));
        }
      } else {
        return Failure(CustomException(message: "Something went wrong"));
      }
    } catch (e) {
      return Failure(CustomException(message: "Network error: $e"));
    }
  }


  Future<Result<T, CustomException>> postWithFile<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    File? file,
    Uint8List? bytes,
    String? filename,
    String? filefield,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final uri = Uri.https(HOST, endpoint);

      // Convert body to a string map
      Map<String, String> stringBody = body.map((key, value) => MapEntry(key, value.toString()));

      // Headers for the request
      Map<String, String> headers = {
        "Content-type": "multipart/form-data",
        "Accept": "application/json",
      };

      // Prepare the multipart request
      var request = http.MultipartRequest('POST', uri);
      request.headers.addAll(headers);
      request.fields.addAll(stringBody);

      // Add file if available
      if (file != null) {
        String? mimeType = lookupMimeType(file.path) ?? 'application/octet-stream';
        List<String> mimeParts = mimeType.split('/');
        request.files.add(
          http.MultipartFile(
            filefield??"file", // Adjust the field name as required by the API
            file.readAsBytes().asStream(),
            file.lengthSync(),
            filename: basename(file.path),
            contentType: MediaType(mimeParts[0], mimeParts[1]),
          ),
        );
      }

      // Add bytes if provided
      if (bytes != null && filename != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            filefield??"file", // Adjust the field name as required by the API
            bytes,
            filename: filename,
            contentType: MediaType('application', 'octet-stream'),
          ),
        );
      }

      // Send the request
      final streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      // Parse the response
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        if(json['status']=="SUCCESS"){
          return Success(fromJson(json['data']!=null && json['data'] is List ? {"data": json['data']}:json['data']??{}),successCode: json['code']);
        }else{
          return Failure(CustomException(message: json['message'],code: json['code']));
        }
      } else {
        return Failure(CustomException(message: "Something went wrong"));
      }
    } catch (e) {
      return Failure(CustomException(message: "Error: ${e.toString()}"));
    }
  }

}
