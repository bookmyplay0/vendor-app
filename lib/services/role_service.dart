import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/role_model.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_preferences.dart';

class RoleService {
  Future<String> addVendorRole(String title, List<int> permission) async {
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final url = Uri.parse(
        '${baseUrl}add_vendor_role');
    print('VENDORID:- $vendorId');
    print('TITLE:- $title');
    final body = {
      'role_title': title,
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'permissions': permission,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final code = jsonResponse['code'] as String;
      final message = jsonResponse['message'] as String;

      if (code == 'SC_01') {
        return message;
        //Toast
      } else {
        return 'Failed to add vendor role: $message';
      }
    } else {
      return 'Failed to add vendor role';
    }
  }

  Future<List<Map<String, dynamic>>> getAllPermissions(String roleID) async {
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final url = Uri.parse(
        '${baseUrl}get_vendor_role_details');
    final body = {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'role_id': roleID
    };
    print('VENDOR ID:-$vendorId');

    final response = await http.post(url, body: body);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      print(jsonResponse);

      final data = jsonResponse['data'] as List<dynamic>;

      final permissionTitles = data
          .map((permission) => {
                'id': permission['id'] as int,
                'title': permission['title'] as String,
              })
          .toList();
      print('Fetched');
      return permissionTitles;
    } else {
      throw Exception('Failed to fetch vendor role details');
    }
  }

  Future<List<Map<String, dynamic>>> fetchVendorRoles() async {
    const apiUrl =
        '${baseUrl}get_vendor_role_list';
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString()
    };

    final response = await http.post(Uri.parse(apiUrl), body: body);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final data = jsonResponse['data'] as List<dynamic>;

      final roleList = data
          .map<Map<String, dynamic>>((role) => {
                'id': role['id'] as int,
                'role_title': role['title'],
              })
          .toList();

      return roleList;
    } else {
      throw Exception('Failed to fetch vendor roles');
    }
  }

  Future<List<VendorRole>> fetchAllRolesDetails() async {
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final vendorRoles =
        await fetchVendorRoles(); // Call the existing function to fetch vendor roles

    List<VendorRole> vendorRoleDetails = [];

    for (var role in vendorRoles) {
      final roleId = role['id'] as int;

      final url = Uri.parse(
          '${baseUrl}get_vendor_role_details');


      final body = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'role_id': roleId.toString(),
      };

      final response = await http.post(url, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final data = jsonResponse['data'] as List<dynamic>;

        List<int> permissions = [];
        for (var roleDetail in data) {
          final permissionId = roleDetail['id'] as int;
          final isChecked = roleDetail['is_checked'] as bool;
          if (isChecked) {
            permissions.add(permissionId);
          }
        }

        final vendorRole = VendorRole(
          vendorId: vendorId,
          roleId: roleId,
          roleTitle: role['role_title'] as String,
          permissions: permissions,
        );
        vendorRoleDetails.add(vendorRole);
      } else {
        throw Exception('Failed to fetch vendor role details');
      }
    }

    return vendorRoleDetails;
  }

  Future<String> updateVendorRole(int roleId, String roleTitle,
      List<int> permissions, BuildContext context) async {
    const apiUrl =
        '${baseUrl}update_vendor_role';

    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId.toString(),
      'staff_is': staffId.toString(),
      'id': roleId.toString(),
      'role_title': roleTitle,
      'permissions': permissions,
    };

    final response = await http.post(Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(body));

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      // final data = jsonResponse['data'] as Map<String, dynamic>;

      return jsonResponse['message'];
    } else {
      throw Exception('Failed to update vendor role');
    }
  }

  static Future<void> deleteRole(int roleId) async {
    const apiUrl =
        '${baseUrl}delete_vendor_role';
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();


    print(roleId);
    final body = jsonEncode({
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'role_id': roleId,

    });

    final response = await http.post(Uri.parse(apiUrl), body: body);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      print(jsonResponse);
      final code = jsonResponse['code'];
      final message = jsonResponse['message'];

      if (code == 'SC_01') {
        print('Vendor role deleted successfully: $message');
      } else {
        throw Exception('Failed to delete vendor role: $message');
      }
    } else {
      throw Exception('Failed to delete vendor role');
    }
  }
}
