



import 'package:flutter/cupertino.dart';

import '../../utils/custom_exception.dart';
import '../../utils/result.dart';
import '../../utils/shared_preferences.dart';
import '../notifications/notification_model.dart';
import 'my_vendor_model.dart';
import 'my_vendor_service.dart';

class MyVendorProvider extends ChangeNotifier{
  //1. Get my vendors

  final _myVendorService=MyVendorService();

  bool _isLoading=false;
  bool get isLoading=>_isLoading;
  set isLoading(bool value){
    _isLoading=value;
    notifyListeners();
  }


  List<MyVendorModel>_vendors=[];
  List<MyVendorModel> get vendors=>_vendors;
  set vendors(List<MyVendorModel>value){
    _vendors=value;
    notifyListeners();
  }

  List<NotificationModel>_notifications=[];
  List<NotificationModel> get notifications=>_notifications;
  set notifications(List<NotificationModel>value){
    _notifications=value;
    notifyListeners();
  }


  int _fromId=0;
  int get fromId=>_fromId;
  set fromId(int value){
    _fromId=value;
    notifyListeners();
  }

  //1. Get my vendors
  Future<List<MyVendorModel>>getMyVendors() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getOriginalVendorId();

    final response = await _myVendorService.getMyVendors(vendorId);
    switch(response){
      case Success<List<MyVendorModel>, CustomException>():
        print(response.value);
        _vendors=response.value;
        bool isFound=false;
        int staffId=await UserSimplePreference.getSelectedStaffId();
        int selectedVendorId=-1;
        for (var vendor in _vendors) {
          if(staffId==vendor.staff_id){
            isFound=true;
            selectedVendorId=vendor.vendor_id!;
          }
        }
        
        await UserSimplePreference.setMyVendors(_vendors);
        
        if(isFound){
          await UserSimplePreference.setSelectedStaffId(staffId);
          await UserSimplePreference.setSelectedVendorId(selectedVendorId);
        }else{
          await UserSimplePreference.setSelectedStaffId(-1);
        }
        
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<List<MyVendorModel>, CustomException>():
        print(response.exception.message);
        isLoading=false;
        notifyListeners();
        throw response.exception;
    }
  }


  //2. Get notifications
  Future<List<NotificationModel>>getNotifications() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getOriginalVendorId();

    final response = await _myVendorService.getNotifications(vendorId,fromId);
    switch(response){
      case Success<List<NotificationModel>, CustomException>():
        print(response.value);
        _notifications=response.value;
        isLoading=false;
        notifyListeners();
        return response.value;
      case Failure<List<NotificationModel>, CustomException>():
        print(response.exception.message);
        isLoading=false;
        if(fromId==0){
          _notifications=[];
        }
        notifyListeners();
        throw response.exception;
    }
  }

  //3. Delete vendor account
  Future<bool>deleteVendorAccount() async{
    isLoading=true;
    notifyListeners();
    final vendorId=await UserSimplePreference.getOriginalVendorId();

    final response = await _myVendorService.deleteVendorAccount(vendorId);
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
}