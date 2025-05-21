import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/role_model.dart';
import '../services/role_service.dart';

class RoleProvider extends ChangeNotifier {
  String title = '';
  List<int> permissions = [];
  int roleId = -1;

  void setTitle(String value) {
    title = value;
    notifyListeners();
  }

  void setRoleId(int value) {
    roleId = value;
    notifyListeners();
  }

  void setPermissions(List<int> value) {
    permissions = value;
    notifyListeners();
  }

  //add permission
  void addPermission(int index) {
    if (!permissions.contains(index)) {
      permissions.add(index);
      notifyListeners();
    }
  }

  //remove permission
  void removePermission(int index) {
    if (permissions.contains(index)) {
      permissions.remove(index);
      notifyListeners();
    }
  }

  //To add a role

  Future<void> addVendorRole(BuildContext context) async {
    final message = await RoleService().addVendorRole(title, permissions);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
    }
    getAllRoles();
  }

  Future<void> updateVendorRole(BuildContext context) async {
    print("DATA CHECK");
    print(roleId);
    print(title);
    print(permissions);

    final message = await RoleService()
        .updateVendorRole(roleId, title, permissions, context);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
    }
    getAllRoles();
  }

  List<VendorRole> allRoles = [];
  Future<void> getAllRoles() async {
    allRoles = await RoleService().fetchAllRolesDetails();
    print(allRoles);
    notifyListeners();
  }

  //A function to clear every variable
  void clear() {
    title = '';
    permissions = [];
    notifyListeners();
  }
}
