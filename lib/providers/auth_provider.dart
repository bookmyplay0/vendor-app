
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:futsal_arena_vendor/models/AuthModel.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/main_page.dart';
import 'package:futsal_arena_vendor/view/signup_page.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../utils/shared_preferences.dart';
import '../view/verify_otp_page.dart';

class AuthProvider extends ChangeNotifier{

  bool isLoading = false;

  progress()
  {
    isLoading = true;
    notifyListeners();
  }

  //Login to get Otp
  final _urlLogin = "${baseUrl}send_vendor_otp";
  LoginResponseModel? loginResponseModel;
  String loginCode = "";
  Future<bool> getOtp(String mobileData,BuildContext context) async {

    isLoading = true;
    notifyListeners();

    try {
      var url = Uri.parse(_urlLogin);
      var queryParams = {
        "mobile" : mobileData,
      };
      var response = await http.post(url, body: queryParams);
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          loginResponseModel =  LoginResponseModel.fromJson(jsonResponse);
          loginCode = loginResponseModel?.code ?? "";
        } else {
          showToast("Something went wrong !");
          return false;
        }
      if(loginCode=="FC_01")
        {
          showToast(loginResponseModel?.message ??"  Validation Error  ");
          return false;
        }
      else if(loginCode=="SC_01")
        {
          showToast(loginResponseModel?.message ??"OTP sent successfully",isError: false);
          return true;
        }
      notifyListeners();
      return false;
    }catch(e){
      notifyListeners();
      showToast("Something went wrong !");
      print(e.toString());
      throw e;
    }
  }

  //Verify OTP
  final _urlOtp = "${baseUrl}verify_vendor_otp";
  OtpResponseModel? otpResponseModel;
  String otpCode = "";
  Future<void> verifyOtp(String mobileData, String otpData, BuildContext context) async {

    isLoading = true;
    notifyListeners();

    try {
      var url = Uri.parse(_urlOtp);
      var queryParams = {
        "mobile" : mobileData,
        "otp" : otpData,
        "fcm_token":UserSimplePreference.getFcmToken()
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            otpResponseModel =  OtpResponseModel.fromJson(jsonResponse);
            otpCode = otpResponseModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }

      if(otpCode=="FC_01")
      {
        showToast(otpResponseModel?.message ??"  Validation Error  ");
      }
      else if(otpCode=="FC_02"){
        showToast(otpResponseModel?.message ??"  Incorrect OTP  ");
      }
      else if(otpCode=="SC_02")
      {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => MainPage(),
          ),
        );
        await UserSimplePreference.setVendorId(otpResponseModel!.data!.id);
        await UserSimplePreference.setVendorName(otpResponseModel!.data!.name);
        await UserSimplePreference.setVendorMobile(otpResponseModel!.data!.mobile);

      }
      else if(otpCode=="SC_01"){
        showToast("  New User (Requires Signup)  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => SignupPage(mobileData),
          ),
        );
      }
      notifyListeners();
    }catch(e){
      notifyListeners();
      showToast("Something went wrong !");
      print(e.toString());
      throw e;
    }
  }


  //New User Signup
  final _urlSignup = "${baseUrl}create_vendor_profile";
  SignupModel? signupModel;
  String signupCode = "";
  Future<void> signupUserProfile(String mobileData, String nameData,File profileData,BuildContext context) async {

    try {
      var url = Uri.parse(_urlSignup);
      var request = http.MultipartRequest('POST', url);   // Create a new multipart request
      request.fields['mobile'] = mobileData;
      request.fields['name'] = nameData;
      request.fields['fcm_token']=UserSimplePreference.getFcmToken();
      request.files.add(await http.MultipartFile.fromPath('profile', profileData.path));   // Add the profile data as a file
      var response = await request.send();
      print(response);

          if (response.statusCode == 200) {
            var jsonResponse = await response.stream.bytesToString();
            var decodedResponse = jsonDecode(jsonResponse);
            signupModel = SignupModel.fromJson(decodedResponse);
            signupCode = signupModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


      if(signupCode=="FC_01")
      {
        showToast("  Validation Error  ");
      }
      else if(signupCode=="FC_02"){
        showToast("  Mobile not verified  ");
      }
      else if(signupCode=="FC_03")
      {
        showToast("  Profile Already Existed  ");
      }
      else if(signupCode=="SC_01"){
        showToast("Profile Created Successfully",isError: false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => MainPage(),
          ),
        );

        await UserSimplePreference.setVendorId(signupModel!.data!.id);
        await UserSimplePreference.setVendorName(signupModel!.data!.name);
        await UserSimplePreference.setVendorMobile(signupModel!.data!.mobile);

      }
    }catch(e){
      print(e.toString());
      showToast("Something went wrong !");
    }
    notifyListeners();
  }

  Future<void> signupUser(String mobileData, String nameData,BuildContext context) async {

    isLoading = true;
    notifyListeners();

    try {
      var url = Uri.parse(_urlSignup);
      var queryParams = {
        "mobile" : mobileData,
        "name" : nameData
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            print(jsonResponse);
            signupModel =  SignupModel.fromJson(jsonResponse);
            signupCode = signupModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


      if(signupCode=="FC_01")
      {
        showToast(signupModel?.message ??"  Validation Error  ");
      }
      else if(signupCode=="FC_02"){
        showToast(signupModel?.message ??"  Mobile not verified  ");
      }
      else if(signupCode=="FC_03")
      {
        showToast(signupModel?.message ??"  Profile Already Existed  ");
      }
      else if(signupCode=="SC_01"){
        showToast(signupModel?.message ??"  Profile Created Successfully  ");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => MainPage(),
          ),
        );

        await UserSimplePreference.setVendorId(signupModel!.data!.id);
        await UserSimplePreference.setVendorName(signupModel!.data!.name);
        await UserSimplePreference.setVendorMobile(signupModel!.data!.mobile);

      }
    }catch(e){
      showToast("Something went wrong !");
      print(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }


  XFile? profileData;
  Future pickSignupImage(int flag) async {
    try {
      final picker = ImagePicker();
      if (flag == 0) //For taking image from gallery
          {
        final pickedImage = await picker.pickImage(source: ImageSource.gallery);
        if (pickedImage == null) {
          return;
        }
        profileData = pickedImage;
      } else if (flag == 1) //For taking image from camera
          {
        final pickedImage = await picker.pickImage(source: ImageSource.camera);
        if (pickedImage == null) {
          return;
        }
        profileData = pickedImage;
      }
    } on PlatformException catch (e) {
      showToast("Something went wrong !");
      print(e.toString());
    }
    notifyListeners();
  }


}