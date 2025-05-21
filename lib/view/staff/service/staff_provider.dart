



import 'package:flutter/cupertino.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/staff/models/manage_staff_model.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_data.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_model.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_service.dart';

import '../../../utils/custom_exception.dart';
import '../../../utils/result.dart';

class StaffProvider extends ChangeNotifier{
  //1. Get staffs list
  //2. Get staff detail
  //3. Add staff detail
  //4. Update staff detail
  //5. Delete staff detail

  final _staffService=StaffService();

  bool _isLoading=false;
  bool get isLoading=>_isLoading;
  set isLoading(bool value){
    _isLoading=value;
    notifyListeners();
  }


  List<StaffModel>_staffs=[];
  List<StaffModel> get staffs=>_staffs;
  set staffs(List<StaffModel>value){
    _staffs=value;
    notifyListeners();
  }

  StaffData? _staffData=null;
  StaffData? get staffData=>_staffData;
  set staffData(StaffData? value){
    _staffData=value;
    notifyListeners();
  }


  ManageStaffModel? _manageStaffModel=null;
  ManageStaffModel? get manageStaffModel=>_manageStaffModel;
  set manageStaffModel(ManageStaffModel? value){
    _manageStaffModel=value;
    notifyListeners();
  }

  Future<void> initStaffModel()async{
    final vendorId=await UserSimplePreference.getVendorId();

    _manageStaffModel=ManageStaffModel(id: -1,vendor_id: vendorId,fields: [],events: []);
    notifyListeners();
  }


  //1. Get staff list
  Future<List<StaffModel>>getStaffs() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();
    final staffId=await UserSimplePreference.getSelectedStaffId();

    final response = await _staffService.getStaffList(vendorId, staffId);
    switch(response){
      case Success<List<StaffModel>, CustomException>():
        print(response.value);
        _staffs=response.value;
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<List<StaffModel>, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //2. Get staff detail
  Future<StaffData?>getStaffDetail(int stfId) async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();
    final staffId=await UserSimplePreference.getSelectedStaffId();

    final response = await _staffService.getStaffDetail(vendorId, staffId,stfId);
    switch(response){
      case Success<StaffData?, CustomException>():
        print(response.value);
        _staffData=response.value;
        if(_staffData!.staff!=null){
          _manageStaffModel!.id=_staffData!.staff!.id;
          _manageStaffModel!.vendor_id=_staffData!.staff!.vendor_id;
          _manageStaffModel!.is_active=_staffData!.staff!.is_active;
          _manageStaffModel!.name=_staffData!.staff!.name;
          _manageStaffModel!.mobile=_staffData!.staff!.mobile;
        }
        if(_staffData!.roles!=null && _staffData!.roles!.isNotEmpty){
          _staffData!.roles!.forEach((role){
            if(role.is_staff_role!){
              _manageStaffModel!.role_id=role.id;
            }
          });
        }

        if(_staffData!.fields!=null && _staffData!.fields!.isNotEmpty){
          _staffData!.fields!.forEach((field){
            if(field.is_selected!){
              _manageStaffModel!.fields!.add(field.id!);
            }
          });
        }

        if(_staffData!.events!=null && _staffData!.events!.isNotEmpty){
          _staffData!.events!.forEach((event){
            if(event.is_selected!){
              _manageStaffModel!.events!.add(event.id!);
            }
          });
        }

        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<StaffData?, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //3. Add staff detail
  Future<StaffModel?>addStaffDetail() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();
    final staffId=await UserSimplePreference.getSelectedStaffId();

    final response = await _staffService.addStaff(_manageStaffModel!, staffId);
    switch(response){
      case Success<StaffModel?, CustomException>():
        print(response.value);
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<StaffModel?, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //4. Update staff detail
  Future<StaffModel?>updateStaffDetail() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();
    final staffId=await UserSimplePreference.getSelectedStaffId();

    final response = await _staffService.updateStaff(_manageStaffModel!, staffId);
    switch(response){
      case Success<StaffModel?, CustomException>():
        print(response.value);
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<StaffModel?, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //5. Delete staff detail
  Future<bool>deleteStaffDetail(int stfId) async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();
    final staffId=await UserSimplePreference.getSelectedStaffId();

    final response = await _staffService.deleteStaff(vendorId,stfId,staffId);
    switch(response){
      case Success<bool, CustomException>():
        print(response.value);
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<bool, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //6. Save vendor fcm token
  Future<bool>saveVendorFcmToken(String token) async{
    notifyListeners();
    final vendorId=await UserSimplePreference.getVendorId();

    final response = await _staffService.saveVendorFcmToken(vendorId,token);
    switch(response){
      case Success<bool, CustomException>():
        notifyListeners();
        return response.value;
      case Failure<bool, CustomException>():
        notifyListeners();
        throw response.exception;
    }
  }


}