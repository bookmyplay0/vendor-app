import 'dart:convert';

import 'package:futsal_arena_vendor/view/myvendor/my_vendor_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSimplePreference {
  static SharedPreferences? _preferences;

  static Future init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static Future setVendorId(int data) async {
    return await _preferences!.setInt("vendorId", data);
  }

  static Future setVendorMobile(String data) async {
    return await _preferences!.setString("vendorMobile", data);
  }


  static Future setTypeId(int data) async {
    return await _preferences!.setInt("typeId", data);
  }

  static Future setType(String data) async {
    return await _preferences!.setString("type", data);
  }

  static Future setVendorName(String data) async {
    return await _preferences!.setString("vendorName", data);
  }

  static int getOriginalVendorId() {
    return _preferences!.getInt("vendorId")??-1;
  }

  static bool checkStaffPermission(String permission){
    List<MyVendorModel>myVendors=getMyVendors();
    int staffId=getSelectedStaffId();
    bool isPermissionGranted=false;
    for (var vendor in myVendors) {
      if(vendor.staff_id==staffId && (vendor.permissions!.contains(permission)||vendor.permissions!.contains("ALL"))){
        isPermissionGranted=true;
      }
    }

    return isPermissionGranted;
  }

  // get vendor details from shared preference
  static int getVendorId() {
    if(getSelectedStaffId()>0){
      return getSelectedVendorId();
    }
    return _preferences!.getInt("vendorId")??-1;
  }

  static Future setSelectedStaffId(int staffId) async {
    return await _preferences!.setInt("staffId", staffId);
  }

  static int getSelectedStaffId() {
    return _preferences!.getInt("staffId")??0;
  }


  static Future setFcmToken(String fcmToken) async {
    return await _preferences!.setString("fcmToken", fcmToken);
  }

  static String getFcmToken() {
    return _preferences!.getString("fcmToken")??"";
  }

  static int getTypeId() {
    return _preferences!.getInt("typeId")??0;
  }

  static String getType() {
    return _preferences!.getString("type")??"";
  }

  static Future setSelectedVendorId(int vendorId) async {
    return await _preferences!.setInt("selectedVendorId", vendorId);
  }

  static int getSelectedVendorId() {
    return _preferences!.getInt("selectedVendorId")??-1;
  }


  static Future<void> setMyVendors(List<MyVendorModel> data) async {
    String encodedData = jsonEncode(data.map((e) => e.toJson()).toList());
    await _preferences!.setString("myVendors", encodedData);
  }

  static Future<void> clear()async{
    await _preferences!.clear();
  }


  static List<MyVendorModel> getMyVendors() {
    String? myVendorsJson = _preferences!.getString("myVendors");

    if (myVendorsJson != null && myVendorsJson.isNotEmpty) {
      List<dynamic> decodedList = jsonDecode(myVendorsJson);
      return decodedList.map((item) => MyVendorModel.fromJson(item)).toList();
    } else {
      return [];
    }
  }
}
