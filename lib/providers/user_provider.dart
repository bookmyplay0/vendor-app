import 'dart:convert';
import 'dart:core';
import 'dart:io';
import 'package:futsal_arena_vendor/view/users_and_roles_page.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';

class UserProvider extends ChangeNotifier{

  bool isLoading = false;

  List<String> rolesList = ["TEAM CAPTAIN","VICE -CAPTAIN","ROLE NAME","ROLE NAME","ROLE NAME"];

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

  XFile? imgAddFile;


  void clearUploadImage(){
    imgAddFile=null;
    notifyListeners();
  }

  Future imageAddUpload(int flag) async {
    try {
      final picker = ImagePicker();
      if (flag == 0) //For taking image from gallery
          {
        final pickedImage = await picker.pickImage(source: ImageSource.gallery);
        if (pickedImage == null) {
          return;
        }
        imgAddFile = pickedImage;
      } else if (flag == 1) //For taking image from camera
          {
        final pickedImage = await picker.pickImage(source: ImageSource.camera);
        if (pickedImage == null) {
          return;
        }
        imgAddFile = pickedImage;
      }
    } on PlatformException catch (e) {
    }
    notifyListeners();
  }


  Future<void> checkID() async
  {
    int? vendorId=await UserSimplePreference.getVendorId();
    getUsersList(vendorId.toString());
    notifyListeners();

  }

  //GET ALL USERS OF THE VENDOR
  List<UserData> allUsersList = [];
  final _urlGetUsersList = "${baseUrl}get_vendor_staff_list";
  UserListModel? userListModel;
  String userListCode = "";
  Future<void> getUsersList(String vendorId) async {

    isLoading = true;
    notifyListeners();

    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    try {
      var url = Uri.parse(_urlGetUsersList);
      var queryParams = {
        "vendor_id" : vendorId.toString(),
        'staff_id': staffId.toString()
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        print(jsonResponse);
        userListModel =  UserListModel.fromJson(jsonResponse);
        userListCode = userListModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if(userListCode=="FC_01")
      {
        showToast("  Validation Error  ");
      }
      else if(userListCode=="SC_01")
      {
        allUsersList = userListModel?.data ?? [];
      }
    }catch(e){
      print(e.toString());
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }

  //VENDOR USER DETAILS FOR EDIT
  List<Role> roleList = [];
  List<Field> fieldsList = [];
  Staff? staff; Role? role; Field? field;
  String roleTitle = "";
  String rolePer = "";
  final _urlVendorUserDetails = "${baseUrl}get_vendor_staff_details";
  VendorUserDetailsModel? vendorUserDetailsModel;
  String detailsCode = "";
  Future<void> getVendorUserEditDetails(String staffId) async {

    isLoading = true;
    notifyListeners();

    int? vendorId=await UserSimplePreference.getVendorId();

    try {
      var url = Uri.parse(_urlVendorUserDetails);
      var queryParams = {
        "vendor_id" : vendorId.toString(),
        "staff_id" : staffId.toString()
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        vendorUserDetailsModel =  VendorUserDetailsModel.fromJson(jsonResponse);
        detailsCode = vendorUserDetailsModel?.code ?? "";
      } else {
        showToast(vendorUserDetailsModel?.message ??"Something went wrong !");
      }
      if(detailsCode=="FC_01")
      {
        showToast(vendorUserDetailsModel?.message ??"  Validation Error  ");
      }
      else if(detailsCode=="FC_02")
      {
        showToast(vendorUserDetailsModel?.message ??"  User profile doesn't exist  ");
      }
      else if(detailsCode=="SC_01")
      {
        roleList = vendorUserDetailsModel?.data.roles ?? [];
        fieldsList = vendorUserDetailsModel?.data.fields ?? [];
        staff = vendorUserDetailsModel?.data.staff;

        if(roleList.isNotEmpty){
          for (var role in roleList) {
            if (role.isStaffRole == true) {
              roleTitle = role.title;
              rolePer = role.rolePermissions;
              break;
            }
          }
        }


      }
    }catch(e){
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }

  //VENDOR USER DETAILS FOR ADD
  List<Role> roleListAdd = [];
  List<Field> fieldsListAdd = [];
  AddDetailsModel? vendorUserAddDetailsModel;
  String detailsAddCode = "";
  Future<void> getVendorUserAddDetails(String vendorId) async {

    isLoading = true;
    notifyListeners();

    int? vendorId=await UserSimplePreference.getVendorId();

    try {
      var url = Uri.parse(_urlVendorUserDetails);
      var queryParams = {
        "vendor_id" : vendorId.toString(),
        "staff_id" : "-1"
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        vendorUserAddDetailsModel =  AddDetailsModel.fromJson(jsonResponse);
        detailsAddCode = vendorUserAddDetailsModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if(detailsAddCode=="FC_01")
      {
        showToast(vendorUserAddDetailsModel?.message ?? "  Validation Error  ");
      }
      else if(detailsAddCode=="FC_02")
      {
        showToast(vendorUserAddDetailsModel?.message ?? "  User profile doesn't exist  ");
      }
      else if(detailsAddCode=="SC_01")
      {
        roleListAdd = vendorUserAddDetailsModel?.data.roles?? [];
        fieldsListAdd = vendorUserAddDetailsModel?.data.fields ?? [];
      }
    }catch(e){
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }

  //UPDATE THE USER'S DETAILS
  final _urlUpdateUser = "${baseUrl}update_vendor_staff";
  UserUpdateModel? userUpdateModel;
  String updateUserCode = "";
  Future<void> updateUserDetailsProfile(String id,String name,String mobile,String isActive,String role,File profileData,List<int> fieldsData,BuildContext context) async {

    try {

      var url = Uri.parse(_urlUpdateUser);
      var request = http.MultipartRequest('POST', url);
      request.headers['Content-Type'] = 'application/json';
      request.fields["id"] = id;
      request.fields['name'] = name;
      request.fields['mobile'] = mobile;
      request.fields['is_active'] = isActive;
      request.fields['role_id'] = role;

      for (int item in fieldsData) {
        request.files
            .add(await http.MultipartFile.fromString('fields[]', item.toString()));
      }


      request.files.add(await http.MultipartFile.fromPath('profile', profileData.path));   // Add the profile data as a file
      var response = await request.send();

      if (response.statusCode == 200) {
        var jsonResponse = await response.stream.bytesToString();
        print(jsonResponse);
        var decodedResponse = jsonDecode(jsonResponse);
        userUpdateModel = UserUpdateModel.fromJson(decodedResponse);
        updateUserCode = userUpdateModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }

      if(updateUserCode=="FC_01")
      {
        showToast("  Validation Error  ");
      }
      else if(updateUserCode=="FC_02"){
        showToast("  User doesn't exits  ");
      }
      else if(updateUserCode=="FC_03")
      {
        showToast("  Failed to update  ");
      }
      else if(updateUserCode=="SC_01"){
        showToast("  Updated Successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const UsersAndRolesPage(),
          ),
        );

      }
    }catch(e){
      showToast("Something went wrong !");
    }
    notifyListeners();
  }


  Future<void> updateUserDetails(String id,String name,String mobile,String isActive,String role,List<int> fields,BuildContext context) async {

    try {
      var url = Uri.parse(_urlUpdateUser);
      var queryParams = {
        "id": id,
        "name": name,
        "mobile": mobile,
        "is_active": isActive,
        "role_id": role,
        "fields": fields,
      };

      var response = await http.post(url, body: jsonEncode(queryParams), headers: {"Content-Type": "application/json"});


      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        userUpdateModel =  UserUpdateModel.fromJson(jsonResponse);
        updateUserCode = userUpdateModel?.code ?? "";
      }  else {
        showToast("Something went wrong !");
      }

      if(updateUserCode=="FC_01")
      {
        showToast(userUpdateModel?.message ??"  Validation Error  ");
      }
      else if(updateUserCode=="FC_02"){
        showToast(userUpdateModel?.message ??"  User doesn't exits  ");
      }
      else if(updateUserCode=="FC_03")
      {
        showToast(userUpdateModel?.message ??"  Failed to update  ");
      }
      else if(updateUserCode=="SC_01"){
        showToast(userUpdateModel?.message ??"  Updated Successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const UsersAndRolesPage(),
          ),
        );

      }
    }catch(e){

      showToast("Something went wrong !");
    }
    notifyListeners();
  }

  //DELETE A USER
  final _urlDeleteUser = "${baseUrl}delete_vendor_staff";
  UserDeleteModel? userDeleteModel;
  String deleteUserCode = "";
  Future<void> deleteUser( String vendorId,String staffId,BuildContext context) async {

    try {
      var url = Uri.parse(_urlDeleteUser);
      var queryParams = {
        "vendor_id" : vendorId,
        "staff_id" : staffId
      };
      var response = await http.post(url, body: queryParams);
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          userDeleteModel =  UserDeleteModel.fromJson(jsonResponse);
          deleteUserCode = userDeleteModel?.code ?? "";
        } else {
          showToast("Something went wrong !");
        }


      if(updateUserCode=="FC_01")
      {
        showToast("  Validation Error  ");
      }
      else if(updateUserCode=="FC_02"){
        showToast("  User doesn't exits  ");
      }
      else if(updateUserCode=="FC_03")
      {
        showToast("  Failed to delete  ");
      }
      else if(deleteUserCode=="SC_01")
      {
        showToast("  User deleted successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const UsersAndRolesPage(),
          ),
        );
      }
    }catch(e){
      showToast("Something went wrong !");
    }
    notifyListeners();
  }


  //ADD USER DETAILS
  final _urlAddUser = "${baseUrl}add_vendor_staff";
  UserAddModel? userAddModel;
  String addUserCode = "";
  Future<void> addUserDetails(String id,String name,String mobile,String isActive,int role,List<int> fields,BuildContext context) async {

    try {
      var url = Uri.parse(_urlAddUser);
      var queryParams = {
        "vendor_id": id,
        "name": name,
        "mobile": mobile,
        "is_active": isActive,
        "role_id": role.toString(),
        "fields": fields,
      };

      var response = await http.post(url, body: jsonEncode(queryParams), headers: {"Content-Type": "application/json"});


      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        userAddModel =  UserAddModel.fromJson(jsonResponse);
        addUserCode = userAddModel?.code ?? "";
      }  else {
        showToast("Something went wrong !");
      }

      if(addUserCode=="FC_01")
      {
        showToast(userAddModel?.message ?? "  VALIDATION ERROR  ");
      }
      else if(addUserCode=="FC_02"){
        showToast(userAddModel?.message ??"  User doesn't exits  ");
      }
      else if(addUserCode=="SC_01"){
        showToast(userAddModel?.message ??"  Updated Successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const UsersAndRolesPage(),
          ),
        );

      }
    }catch(e){
      showToast("Something went wrong !");
    }
    notifyListeners();
  }

  Future<void> addUserDetailsProfile(String id,String name,String mobile,String isActive,int role,File profileData,List<int> fieldsData,BuildContext context) async {

    try {

      var url = Uri.parse(_urlAddUser);
      var request = http.MultipartRequest('POST', url);
      request.headers['Content-Type'] = 'application/json';
      request.fields["vendor_id"] = id;
      request.fields['name'] = name;
      request.fields['mobile'] = mobile;
      request.fields['is_active'] = isActive;
      request.fields['role_id'] = role.toString();

      for (int item in fieldsData) {
        request.files
            .add(await http.MultipartFile.fromString('fields[]', item.toString()));
      }

      request.files.add(await http.MultipartFile.fromPath('profile', profileData.path));   // Add the profile data as a file
      var response = await request.send();

          if (response.statusCode == 200) {
            var jsonResponse = await response.stream.bytesToString();
            print(jsonResponse);
            var decodedResponse = jsonDecode(jsonResponse);
            userAddModel =  UserAddModel.fromJson(decodedResponse);
            addUserCode = userAddModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


          print(addUserCode);
      if(addUserCode=="FC_01")
      {
        showToast(userAddModel?.message ??"  Validation Error  ");
      }
      else if(addUserCode=="FC_02"){
        showToast(userAddModel?.message ??"  User doesn't exits  ");
      }
      else if(addUserCode=="SC_01"){
        showToast(userAddModel?.message ??"  Updated Successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const UsersAndRolesPage(),
          ),
        );
      }
    }catch(e){
      showToast("Something went wrong !");
    }
    notifyListeners();
  }



}

