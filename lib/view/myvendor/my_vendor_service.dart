

import '../../utils/api_service.dart';
import '../../utils/constants.dart';
import '../../utils/custom_exception.dart';
import '../../utils/result.dart';
import '../notifications/notification_model.dart';
import 'my_vendor_model.dart';

class MyVendorService{
  //1. Get my vendors
  //2. Get notifications

  //1. Get my vendors
  Future<Result<List<MyVendorModel>,CustomException>>getMyVendors(int vendorId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId};

    return await apiService.post<List<MyVendorModel>>(
      endpoint: ApiClient.GET_MY_VENDORS,
      body: data,
      fromJson: (json) => json.isNotEmpty?json['data'].map<MyVendorModel>((i) => MyVendorModel.fromJson(i)).toList():null,
    );
  }


  Future<Result<List<NotificationModel>,CustomException>>getNotifications(int vendorId,int fromId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId,'from_id':fromId};

    return await apiService.post<List<NotificationModel>>(
      endpoint: ApiClient.GET_NOTIFICATIONS,
      body: data,
      fromJson: (json) => json.isNotEmpty?json['data'].map<NotificationModel>((i) => NotificationModel.fromJson(i)).toList():null,
    );
  }

  Future<Result<bool,CustomException>>deleteVendorAccount(int vendorId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId};

    return await apiService.post<bool>(
      endpoint: ApiClient.DELETE_VENDOR_ACCOUNT,
      body: data,
      fromJson: (json) =>json.isEmpty,
    );
  }
}