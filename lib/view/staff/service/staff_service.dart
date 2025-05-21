

import 'package:futsal_arena_vendor/view/staff/models/manage_staff_model.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_data.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_model.dart';

import '../../../utils/api_service.dart';
import '../../../utils/constants.dart';
import '../../../utils/custom_exception.dart';
import '../../../utils/result.dart';

class StaffService{
  //1. Get staffs list
  //2. Get staff detail
  //3. Add staff detail
  //4. Update staff detail
  //5. Delete staff detail
  //6. Save fcm token


  //1. Get staffs list
  Future<Result<List<StaffModel>,CustomException>>getStaffList(int vendorId,int staffId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId,'staff_id':staffId};

    return await apiService.post<List<StaffModel>>(
      endpoint: ApiClient.GET_STAFF_LIST,
      body: data,
      fromJson: (json) => json.isNotEmpty?json['data'].map<StaffModel>((i) => StaffModel.fromJson(i)).toList():null,
    );
  }


  //2. Get staff detail
  Future<Result<StaffData?,CustomException>>getStaffDetail(int vendorId,int staffId,int stfId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId,'staff_id':staffId,'stf_id':stfId};

    return await apiService.post<StaffData?>(
      endpoint: ApiClient.GET_STAFF_DETAIL,
      body: data,
      fromJson: (json) => json.isNotEmpty?StaffData.fromJson(json):null,
    );
  }


  //3. Add staff
  Future<Result<StaffModel?,CustomException>>addStaff(ManageStaffModel data,int staffId)async{
    final apiService = ApiService();
    final d=data.toJson();
    d.addAll({'staff_id':staffId});

    return await apiService.post<StaffModel?>(
      endpoint: ApiClient.ADD_STAFF_DETAIL,
      body: d,
      fromJson: (json) => json.isNotEmpty?StaffModel.fromJson(json):null,
    );
  }


  //4. Update staff
  Future<Result<StaffModel?,CustomException>>updateStaff(ManageStaffModel data,int staffId)async{
    final apiService = ApiService();
    final d=data.toJson();
    d.addAll({'staff_id':staffId});

    return await apiService.post<StaffModel?>(
      endpoint: ApiClient.UPDATE_STAFF_DETAIL,
      body: d,
      fromJson: (json) => json.isNotEmpty?StaffModel.fromJson(json):null,
    );
  }


  //5. Delete staff
  Future<Result<bool,CustomException>>deleteStaff(int vendorId,int stfId,int staffId)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId,'staff_id':staffId,'stf_id':stfId};

    return await apiService.post<bool>(
      endpoint: ApiClient.DELETE_STAFF_DETAIL,
      body: data,
      fromJson: (json) => json.isEmpty,
    );
  }


  //6. Save vendor fcm token
  Future<Result<bool,CustomException>>saveVendorFcmToken(int vendorId,String fcmToken)async{
    final apiService = ApiService();
    final data = {'vendor_id': vendorId,'fcm_token':fcmToken};

    return await apiService.post<bool>(
      endpoint: ApiClient.SAVE_VENDOR_FCM_TOKEN,
      body: data,
      fromJson: (json) => json.isEmpty,
    );
  }


}