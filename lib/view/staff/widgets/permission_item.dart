


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_permission.dart';

class PermissionItem extends StatelessWidget{
  String permission;
  bool hasPermission;

  PermissionItem(this.permission, this.hasPermission);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(hasPermission?Icons.check:Icons.clear,color: hasPermission?Colors.green:Colors.red,size: 18,),
        SizedBox(width: 4,),
        Text(permission,style: TextStyle(color: Colors.black,fontSize: 14),)
      ],
    );
  }
}

