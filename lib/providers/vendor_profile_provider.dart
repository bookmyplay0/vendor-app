import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/vendor_detail_model.dart';
import '../utils/constants.dart';
import 'package:http/http.dart' as http;

import '../utils/shared_preferences.dart';
import '../widgets/loading_dialog.dart';

class VendorProfileProvider extends ChangeNotifier{
  
  bool isLoading = false;

  final _url = "${baseUrl}get_vendor_profile";
  VendorDetails? vendorDetails;
  String responseCode = "";
  Future<void> getVendorDetails() async {
    isLoading = true;
    notifyListeners();

    int? vendorId=await UserSimplePreference.getOriginalVendorId();

    try {
      var url = Uri.parse(_url);
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        "id": vendorId.toString(),
        'staff_id': staffId.toString()
        };
      var response = await http.post(url, body: queryParams);
            if (response.statusCode == 200) {
              var jsonResponse = jsonDecode(response.body);
              vendorDetails = VendorDetails.fromJson(jsonResponse);
              responseCode = vendorDetails?.code ?? "";
            } else {
              showToast("Something went wrong !");
            }

      if (responseCode == "FC_01") {
        showToast(vendorDetails?.message ?? "  Validation Error  ");
      } else if (responseCode == "FC_02") {
        showToast(vendorDetails?.message ?? "  Vendor doesn't exist  ");
      }else if (responseCode == "SC_01") {}

    } catch (e) {
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }


  XFile? imgFile;
  Future imageUpload(int flag) async {
    try {
      final picker = ImagePicker();
      if (flag == 0) //For taking image from gallery
          {
        final pickedImage = await picker.pickImage(source: ImageSource.gallery);
        if (pickedImage == null) {
          return;
        }
        imgFile = pickedImage;
      } else if (flag == 1) //For taking image from camera
          {
        final pickedImage = await picker.pickImage(source: ImageSource.camera);
        if (pickedImage == null) {
          return;
        }
        imgFile = pickedImage;
      }
    } on PlatformException {
    }
    notifyListeners();
  }

  void removeAttachedImageFile() {
    if (imgFile != null) {
      File(imgFile!.path).deleteSync();
      imgFile = null;
    }
  }


  //Edit vendor
  final _urlUpdateVendor = "${baseUrl}update_vendor_profile";
  ProfileUpdate? profileUpdate;
  String statusCode = "";
  Future<void> updateVendorProfile(String nameData,File profileData,BuildContext context) async {

    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Updating Profile...',)
    );

    try {
      var url = Uri.parse(_urlUpdateVendor);
      int? staffId= await UserSimplePreference.getSelectedStaffId();
      int? vendorId=await UserSimplePreference.getOriginalVendorId();

      var request = http.MultipartRequest('POST', url);   // Create a new multipart request
      request.fields['vendor_id'] = vendorId.toString();
      request.fields['staff_id']=staffId.toString();
      request.fields['name'] = nameData;
      request.files.add(await http.MultipartFile.fromPath('profile', profileData.path));   // Add the profile data as a file
      var response = await request.send();

          if (response.statusCode == 200) {
            var jsonResponse = await response.stream.bytesToString();
            var decodedResponse = jsonDecode(jsonResponse);
            profileUpdate = ProfileUpdate.fromJson(decodedResponse);
            statusCode = profileUpdate?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


      if(statusCode=="FC_01")
      {
        showToast(profileUpdate?.message ??"  Validation Error  ");
      }
      else if(statusCode=="FC_02")
      {
        showToast("  Vendor not found  ");
      }
      else if(statusCode=="SC_01"){

        showToast("  Profile Updated Successfully  ",);
        getVendorDetails();
      }

      Navigator.of(context, rootNavigator: true).pop();
      
    }catch(e){
      Navigator.of(context, rootNavigator: true).pop();
      showToast("Something went wrong !");
    }
    notifyListeners();
  }

  Future<void> updateVendor(String nameData,BuildContext context) async {

    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Updating Profile...',)
    );

    try {
      var url = Uri.parse(_urlUpdateVendor);
      int? staffId= await UserSimplePreference.getSelectedStaffId();
      int? vendorId=await UserSimplePreference.getOriginalVendorId();

      var queryParams = {
        "vendor_id" : vendorId.toString(),
        "staff_id": staffId.toString(),
        "name" : nameData
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            profileUpdate =  ProfileUpdate.fromJson(jsonResponse);
            statusCode = profileUpdate?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


      if(statusCode=="FC_01")
      {
        showToast(profileUpdate?.message ??"  Validation Error  ");
      }
      else if(statusCode=="FC_02")
      {
        showToast("  Vendor not found  ");
      }
      else if(statusCode=="SC_01"){

        showToast("  Profile Updated Successfully  ");
        getVendorDetails();
        }
      Navigator.of(context, rootNavigator: true).pop();
    }catch(e){
      Navigator.of(context, rootNavigator: true).pop();
      showToast("Something went wrong !");
    }

    isLoading = false;
    notifyListeners();
  }


}
