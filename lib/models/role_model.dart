class VendorRole {
  final int vendorId;
  final int roleId;
  final String roleTitle;
  final List<int> permissions;

  VendorRole({
    required this.vendorId,
    required this.roleId,
    required this.roleTitle,
    required this.permissions,
  });

  factory VendorRole.fromJson(Map<String, dynamic> json) {
    return VendorRole(
      vendorId: int.parse(json['vendor_id'].toString()),
      roleId: int.parse(json['role_id'].toString()),
      roleTitle: json['role_title'],
      permissions: List<int>.from(json['permissions']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vendor_id': vendorId,
      'role_id': roleId,
      'role_title': roleTitle,
      'permissions': permissions,
    };
  }
}
