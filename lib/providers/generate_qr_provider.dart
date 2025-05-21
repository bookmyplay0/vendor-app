import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/generate_qr_model.dart';
import '../utils/constants.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../utils/shared_preferences.dart';


class QrProvider extends ChangeNotifier{


  List<Datum> dataFields = [];
  bool isLoading = false;

  final _urlQrFields = "${baseUrl}get_vendor_all_fields";
  QrFieldModel? qrFieldModel;
  String qrStatusCode = "";
  Future<void> getQrFields(int flag) async {

    // if(flag==1)
    //   {
    //     isLoading = true;
    //     notifyListeners();
    //   }


    int? staffId= await UserSimplePreference.getSelectedStaffId();
    int? vendorId=await UserSimplePreference.getVendorId();

    // try {
      var url = Uri.parse(_urlQrFields);
      var queryParams = {
        "vendor_id" : vendorId.toString(),
        'staff_id': staffId.toString()
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            qrFieldModel =  QrFieldModel.fromJson(jsonResponse);
            qrStatusCode = qrFieldModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }

      if(qrStatusCode=="FC_01")
      {
        showToast(qrFieldModel?.message ??"  Validation Error  ");
      }
      else if(qrStatusCode=="SC_01")
      {
          dataFields = qrFieldModel?.data ?? [];
      }
    // }catch(e){
    //   showToast("Something went wrong !");
    // }
    isLoading = false;
    notifyListeners();
  }

  //UPDATE THE FIELD OWNER
  final _urlFieldOwner = "${baseUrl}change_vendor_owner_name";
  FieldOwnerModel? fieldOwnerModel;
  String fieldOwnerCode = "";
  Future<void> getFieldOwner(String fieldID, String fieldOwner) async {
    int? staffId= await UserSimplePreference.getSelectedStaffId();
    int? vendorId=await UserSimplePreference.getVendorId();

    // try {
      var url = Uri.parse(_urlFieldOwner);
      var queryParams = {
        "vendor_id" : vendorId.toString(),
        'staff_id': staffId.toString(),
        "field_id" : fieldID,
        "field_owner" : fieldOwner
      };
      var response = await http.post(url, body: queryParams);
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          fieldOwnerModel =  FieldOwnerModel.fromJson(jsonResponse);
          fieldOwnerCode = fieldOwnerModel?.code ?? "";
        } else {
          showToast("Something went wrong !");
        }

      if(fieldOwnerCode=="FC_01")
      {
        showToast(fieldOwnerModel?.message ??"  Validation Error  ");
      }
      else if(fieldOwnerCode=="SC_01")
      {
        getQrFields(0);
        showToast(fieldOwnerModel?.message ??"Updated successfully",isError: false);
      }
    // }catch(e){
    //   showToast("Something went wrong !");
    // }
    notifyListeners();
  }



}
